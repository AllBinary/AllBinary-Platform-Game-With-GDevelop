# Generated Code Do Not Modify
# package org.allbinary.game.init

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from org.allbinary.game.layer.GDCameraProjection import GDCameraProjection
from org.microemu.device.swt.SwtDisplayGraphics import SwtDisplayGraphics


@java_inherited_overloads
class GDSwtCameraProjection(GDCameraProjection):
    @java_inherited_overloads
    class WidthGraphics(SwtDisplayGraphics):
        def _java_defaults(self):
            vars(self).setdefault("scale", 0.0)
            vars(self).setdefault("origin", 0)

        def _init_fields(self) -> None:
            if "scale" not in vars(self): self.scale: float = 0.0
            if "origin" not in vars(self): self.origin: int = 0
        

        def __init__(self, graphics: SwtDisplayGraphics, scale: float, origin: int) -> None:
            __class__._java_defaults(self)
            super().__init__(graphics.g, graphics.getImage())
            __class__._init_fields(self)
            self.scale = scale
            self.origin = origin
        

        def drawImage(self, image: Image, x: int, y: int, anchor: int) -> None:
            from javax.microedition.lcdui.Graphics import Graphics
            from javax.microedition.lcdui.Image import Image
            sourceWidth: int = image.getWidth()
            height: int = image.getHeight()
            width: int = java_round(float(sourceWidth) * self.scale, 32)
            if width <= 0:
                return
            left: int = (_jw if (_jw := self.origin + java_round(float(((_jw if (_jw := x - self.origin) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * self.scale, 32)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            dx: int = (width if (anchor & Graphics.RIGHT) != 0 else (java_idiv(width, 2) if (anchor & Graphics.HCENTER) != 0 else 0))
            dy: int = (height if (anchor & Graphics.BOTTOM) != 0 else (java_idiv(height, 2) if (anchor & Graphics.VCENTER) != 0 else 0))
            self.g.drawImage(image.getImage(), 0, 0, sourceWidth, height, (_jw if (_jw := left - dx) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y - dy) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), width, height)

    def __init__(self) -> None:
        super().__init__()
    

    def readFrame(self, graphics: Graphics, pixels: list[int], width: int, height: int) -> bool:
        from javax.microedition.lcdui.Graphics import Graphics
        from javax.microedition.lcdui.Image import Image
        from org.eclipse.swt.graphics.ImageData import ImageData
        from org.microemu.device.swt.SwtMutableImage import SwtMutableImage
        if not (isinstance(graphics, SwtDisplayGraphics)):
            return False
        display: SwtDisplayGraphics = graphics
        if not (isinstance(display.getImage(), SwtMutableImage)):
            return False
        image: SwtMutableImage = display.getImage()
        if image.getWidth() < width or image.getHeight() < height:
            return False
        data: ImageData = (image.getImage()).getImageData()
        if not (data.palette.isDirect):
            return False
        for y in range(0, height):
            getattr(data, "getPixels_j5_2", data.getPixels)(0, y, width, pixels, (_jw if (_jw := y * width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        red: int = data.palette.redMask
        green: int = data.palette.greenMask
        blue: int = data.palette.blueMask
        if red != 0xff0000 or green != 0xff00 or blue != 0xff:
            r: int = Integer.numberOfTrailingZeros(red)
            g: int = Integer.numberOfTrailingZeros(green)
            b: int = Integer.numberOfTrailingZeros(blue)
            for i in range(0, (_jw if (_jw := width * height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                pixel: int = pixels[i]
                pixels[i] = (((((((_jw if (_jw := (((pixel & red)) % 0x100000000) >> ((r) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) << ((16) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | (((((((_jw if (_jw := (((pixel & green)) % 0x100000000) >> ((g) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) << ((8) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | ((_jw if (_jw := (((pixel & blue)) % 0x100000000) >> ((b) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        return True
    

    def viewport(self, graphics: Graphics, x: int, y: int, scaleX: float, scaleY: float) -> bool:
        from javax.microedition.lcdui.Graphics import Graphics
        from org.eclipse.swt.graphics.Transform import Transform
        from org.eclipse.swt.widgets.Display import Display
        if not (isinstance(graphics, SwtDisplayGraphics)):
            return False
        transform: Transform = Transform(Display.getDefault())
        try:
            transform.setElements(scaleX, 0.0, 0.0, scaleY, float(x), float(y))
            (graphics).g.setTransform(transform)
        finally:
            transform.dispose()
        return True
    

    def supportsSliderRotation(self) -> bool:
        return True
    

    def rotateSlider(self, graphics: Graphics, zoom: float, angle: int, centerX: int, centerY: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        from org.allbinary.game.layout.GDUtil import GDUtil
        from org.eclipse.swt.graphics.Transform import Transform
        from org.eclipse.swt.widgets.Display import Display
        if not (isinstance(graphics, SwtDisplayGraphics)):
            return
        matrix: Transform = Transform(Display.getDefault())
        try:
            swt: SwtDisplayGraphics = graphics
            util: GDUtil = GDUtil.getInstance()
            scale: float = zoom
            matrix.setElements(scale, 0.0, 0.0, scale, java_divide(util.SceneWindowWidth() * (1.0 - scale), 2), java_divide(util.SceneWindowHeight() * (1.0 - scale), 2))
            matrix.translate(float(centerX), float(centerY))
            matrix.rotate(float(angle))
            matrix.translate(float((_jw if (_jw := -centerX) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), float((_jw if (_jw := -centerY) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
            swt.g.setTransform(matrix)
        finally:
            matrix.dispose()
    

    def supportsWidthScale(self) -> bool:
        return True
    

    def scaleWidth(self, graphics: Graphics, widthScale: float, originX: int) -> Graphics:
        from javax.microedition.lcdui.Graphics import Graphics
        if not (isinstance(graphics, SwtDisplayGraphics)):
            return graphics
        return GDSwtCameraProjection.WidthGraphics(graphics, widthScale, originX)
    

    def reflect(self, graphics: Graphics, zoom: float, y: int, height: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        from org.allbinary.game.layout.GDUtil import GDUtil
        from org.eclipse.swt.graphics.Transform import Transform
        from org.eclipse.swt.widgets.Display import Display
        if not (isinstance(graphics, SwtDisplayGraphics)):
            return
        matrix: Transform = Transform(Display.getDefault())
        try:
            util: GDUtil = GDUtil.getInstance()
            scale: float = zoom
            matrix.setElements(scale, 0.0, 0.0, -scale, java_divide(util.SceneWindowWidth() * (1.0 - scale), 2), java_divide(util.SceneWindowHeight() * (1.0 - scale), 2) + float(((_jw if (_jw := 2 * y + height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * scale)
            (graphics).g.setTransform(matrix)
        finally:
            matrix.dispose()
    

    def transform(self, graphics: Graphics, zoom: float) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        from org.allbinary.game.layout.GDUtil import GDUtil
        from org.eclipse.swt.graphics.Transform import Transform
        from org.eclipse.swt.widgets.Display import Display
        if not (isinstance(graphics, SwtDisplayGraphics)):
            return
        matrix: Transform = Transform(Display.getDefault())
        try:
            util: GDUtil = GDUtil.getInstance()
            scale: float = zoom
            matrix.setElements(scale, 0.0, 0.0, scale, java_divide(util.SceneWindowWidth() * (1.0 - scale), 2), java_divide(util.SceneWindowHeight() * (1.0 - scale), 2))
            (graphics).g.setTransform(matrix)
        finally:
            matrix.dispose()
# from javax.microedition.lcdui.Graphics import Graphics
# from javax.microedition.lcdui.Image import Image
# from org.allbinary.game.layout.GDUtil import GDUtil
# from org.eclipse.swt.graphics.Transform import Transform
# from org.eclipse.swt.graphics.ImageData import ImageData
# from org.microemu.device.swt.SwtMutableImage import SwtMutableImage
# from org.eclipse.swt.widgets.Display import Display


