# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from java.lang.JavaRuntimeStatic import lazy_static


# Score and retry controls for the GameOverDialog extension. 
class GDGameOverDialog:
    EMPTY: GDGameOverDialog = None

    def _init_fields(self) -> None:
        if "header" not in vars(self): self.header: str = None
        if "highScore" not in vars(self): self.highScore: str = None
        if "retry" not in vars(self): self.retry: str = None
        if "maximum" not in vars(self): self.maximum: int = 0
        if "bounds" not in vars(self): self.bounds: list[int] = None
        if "ready" not in vars(self): self.ready: bool = False
        self.scoreLabel: str = ""
        self.challenge: str = ""
    

    def __init__(self, header: str, highScore: str, retry: str, maximum: int, bounds: list[int]) -> None:
        __class__._init_fields(self)
        self.header = header
        self.highScore = highScore
        self.retry = retry
        self.maximum = maximum
        self.bounds = bounds
    

    def reset(self) -> None:
        self.ready = False
    

    def setScore(self, score: int) -> None:
        self.scoreLabel = "You got " + str(score) + " points!"
        self.challenge = ("Can you get " + str(self.maximum) + " points?" if score < self.maximum else self.highScore)
        self.ready = True
    

    def retryClicked(self, state: GDInstructionState, layer: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return self.ready and java_predicate(layer, "isVisible") and state.titleHit(layer, self.bounds) == 0
    

    def paint(self, graphics: Graphics, x: int, y: int, width: int, height: int) -> None:
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from javax.microedition.lcdui.Font import Font
        from javax.microedition.lcdui.Graphics import Graphics
        if not (self.ready) or width <= 0 or height <= 0 or self.bounds[0] <= 0 or self.bounds[1] <= 0:
            return
        font: Font = graphics.getFont()
        color: int = graphics.getColor()
        try:
            center: int = (_jw if (_jw := x + java_idiv(width, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            GDSettingsDialog.box(graphics, x, y, width, height, 0x20213b)
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, max(12, java_idiv(height, 11))))
            GDSettingsDialog.center(graphics, self.header, center, (_jw if (_jw := y + java_idiv(height, 4)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, max(10, java_idiv(height, 16))))
            GDSettingsDialog.center(graphics, self.scoreLabel, center, (_jw if (_jw := y + java_idiv((_jw if (_jw := height * 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 5)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            GDSettingsDialog.center(graphics, self.challenge, center, (_jw if (_jw := y + java_idiv((_jw if (_jw := height * 3) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 5)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            left: int = (_jw if (_jw := x + java_idiv((_jw if (_jw := self.bounds[2] * width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.bounds[0])) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            top: int = (_jw if (_jw := y + java_idiv((_jw if (_jw := self.bounds[3] * height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.bounds[1])) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            w: int = java_idiv((_jw if (_jw := self.bounds[4] * width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.bounds[0])
            h: int = java_idiv((_jw if (_jw := self.bounds[5] * height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.bounds[1])
            GDSettingsDialog.box(graphics, left, top, w, h, 0x783ac2)
            GDSettingsDialog.center(graphics, self.retry, (_jw if (_jw := left + java_idiv(w, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + java_idiv(h, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        finally:
            graphics.setFont(font)
            graphics.setColor(color)
# from javax.microedition.lcdui.Font import Font
# from javax.microedition.lcdui.Graphics import Graphics
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer


def _GDGameOverDialog_EMPTY() -> object:
    return GDGameOverDialog("", "", "", 0, [0] * (0))

lazy_static(GDGameOverDialog, "EMPTY", _GDGameOverDialog_EMPTY)

