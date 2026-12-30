# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin


# The FlashTransitionPainter object paints in camera space even if its origin is off screen. 
class GDFlashTransition:
    NONE: list[GDFlashTransition] = [None] * (0)

    def _init_fields(self) -> None:
        if "clock" not in vars(self): self.clock: GDInstructionState = None
        if "start" not in vars(self): self.start: int = 0
        if "duration" not in vars(self): self.duration: int = 0
        if "color" not in vars(self): self.color: int = 0
        if "opacity" not in vars(self): self.opacity: int = 0
        if "type_" not in vars(self): self.type_: str = None
        if "direction" not in vars(self): self.direction: str = None
        self.row: list[int] = [0] * (0)
    

    def __init__(self, clock: GDInstructionState, color: int, seconds: float, type_: str, direction: str, opacity: int) -> None:
        __class__._init_fields(self)
        self.clock = clock
        self.start = clock.sceneTime()
        self.duration = max(0, java_round(seconds * 1000.0))
        self.color = color & 0xffffff
        self.opacity = (255 if opacity <= 0 else min(255, opacity))
        self.type_ = ("Flash" if java_predicate(type_, "isEmpty") else type_)
        self.direction = direction
    

    def ended(self) -> bool:
        return self.clock.sceneTime() - self.start >= self.duration
    

    def progress(self) -> float:
        elapsed: int = max(0, self.clock.sceneTime() - self.start)
        t: float = (1 if self.duration == 0 else java_fmin(1.0, (float(elapsed) / float(self.duration) if float(self.duration) else java_fdiv(float(elapsed), float(self.duration)))))
        if java_equals(self.direction, "Backward"):
            return 1.0 - t
        if java_equals(self.direction, "Both"):
            return java_fmin(2.0 * t, 2.0 * (1.0 - t))
        return t
    

    def paint(self, graphics: Graphics) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        progress: float = self.progress()
        if progress <= 0.0:
            return
        left: int = graphics.getClipX()
        top: int = graphics.getClipY()
        width: int = graphics.getClipWidth()
        height: int = graphics.getClipHeight()
        if width <= 0 or height <= 0:
            return
        alpha: int = ((_jw if (_jw := java_round(progress * float(self.opacity))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if java_equals(self.type_, "Flash") else self.opacity)
        if alpha == 0:
            return
        w: int = ((_jw if (_jw := java_round(progress * float(width))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if java_equals(self.type_, "Horizontal") else width)
        h: int = ((_jw if (_jw := java_round(progress * float(height))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if java_equals(self.type_, "Vertical") else height)
        if w == 0 or h == 0:
            return
        circle: bool = java_equals(self.type_, "Circular") and progress < 1.0
        radius: int = java_d2i(math.ceil((math.hypot(width, height) * 0.5 + 1) * progress))
        if alpha == 255:
            original: int = graphics.getColor()
            try:
                graphics.setColor((0xff000000 - 0x100000000) | self.color)
                if circle:
                    graphics.fillArc((_jw if (_jw := left + java_idiv(width, 2) - radius) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + java_idiv(height, 2) - radius) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := radius * 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := radius * 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0, 360)
                else:
                    graphics.fillRect(left, top, w, h)
            finally:
                graphics.setColor(original)
            return
        if len(self.row) < w:
            self.row = [0] * (w)
        Arrays.fill(self.row, (((((alpha) << ((24) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | self.color)
        for y in range(0, h):
            inset: int = 0
            if circle:
                dy: int = (_jw if (_jw := y - java_idiv(height, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if (dy if dy == -2147483648 else abs(dy)) >= radius:
                    continue
                half: int = java_d2i(math.sqrt(float(radius) * float(radius) - float(dy) * float(dy)))
                inset = max(0, (_jw if (_jw := java_idiv(width, 2) - half) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            graphics.drawRGB(self.row, 0, w, (_jw if (_jw := left + inset) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + y) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := w - 2 * inset) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 1, True)
# from java.util.Arrays import Arrays
# from javax.microedition.lcdui.Graphics import Graphics


