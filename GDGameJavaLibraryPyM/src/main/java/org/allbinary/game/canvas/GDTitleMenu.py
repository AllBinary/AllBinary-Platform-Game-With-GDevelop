# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


# Selection and hit areas for a sprite-backed GDevelop title menu. 
class GDTitleMenu:
    EMPTY: GDTitleMenu = None

    def _init_fields(self) -> None:
        if "horizontal" not in vars(self): self.horizontal: bool = False
        if "keyboard" not in vars(self): self.keyboard: bool = False
        if "names" not in vars(self): self.names: list[str] = None
        if "disabled" not in vars(self): self.disabled: list[bool] = None
        if "bounds" not in vars(self): self.bounds: list[int] = None
        if "selected" not in vars(self): self.selected: int = 0
        self.clicked_field: str = ""
        self.lastFrame: int = -1
        if "focused" not in vars(self): self.focused: bool = False
        if "initialized" not in vars(self): self.initialized: bool = False
        if "initialVisibility" not in vars(self): self.initialVisibility: bool = False
    

    def __init__(self, horizontal: bool, keyboard: bool, names: list[str], bounds: list[int]) -> None:
        __class__._init_fields(self)
        self.horizontal = horizontal
        self.keyboard = keyboard
        self.names = names
        self.disabled = [False] * (len(names))
        self.bounds = bounds
    

    def clicked(self) -> str:
        return self.clicked_field
    

    def move(self, step: int) -> None:
        for i in range(0, len(self.names)):
            self.selected = java_irem(((_jw if (_jw := self.selected + step + len(self.names)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), len(self.names))
            if not (self.disabled[self.selected]):
                break
    

    def enable(self, name: str, enabled: bool) -> None:
        for i in range(0, len(self.names)):
            if java_equals(self.names[i], name):
                self.disabled[i] = not (enabled)
                if not (enabled) and self.selected == i:
                    self.move(1)
    

    def show(self, layer: GDGameLayer, visible: bool) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.initialized):
            self.initialVisibility = visible
            self.initialized = True
        layer.setVisible(visible)
        self.clicked_field = ""
        self.focused = False
        self.selected = 0
        if len(self.disabled) > 0 and self.disabled[0]:
            self.move(1)
    

    def reset(self, layer: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.lastFrame = -1
        for i in range(0, len(self.disabled)):
            self.disabled[i] = False
        self.show(layer, self.initialVisibility)
    

    def input(self, state: GDInstructionState, layer: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (java_predicate(layer, "isVisible")) or len(self.names) == 0:
            return False
        if self.lastFrame == state.frameIndex():
            return not (java_predicate(self.clicked_field, "isEmpty"))
        self.lastFrame = state.frameIndex()
        self.clicked_field = ""
        hit: int = state.titleHit(layer, self.bounds)
        if hit >= 0 and not (self.disabled[hit]):
            self.selected = hit
            self.focused = True
            self.clicked_field = self.names[hit]
        elif self.keyboard:
            next: bool = state.justPressed(("Right" if self.horizontal else "Down")) or state.justPressed(("d" if self.horizontal else "s"))
            previous: bool = state.justPressed(("Left" if self.horizontal else "Up")) or state.justPressed(("a" if self.horizontal else "w"))
            if next or previous:
                self.move((1 if next else -1))
                self.focused = True
            if not (self.disabled[self.selected]) and (state.justPressed("Return") or state.justPressed("Space")):
                self.clicked_field = self.names[self.selected]
        return not (java_predicate(self.clicked_field, "isEmpty"))
    

    def paint(self, graphics: Graphics, x: int, y: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        for i in range(0, len(self.names)):
            index: int = (_jw if (_jw := 2 + 4 * i) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            left: int = (_jw if (_jw := x + self.bounds[index]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            top: int = (_jw if (_jw := y + self.bounds[index + 1]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            width: int = self.bounds[index + 2]
            height: int = self.bounds[index + 3]
            if self.disabled[i]:
                graphics.setColor(0x393939)
                for row in range(0, height, 3):
                    graphics.fillRect(left, (_jw if (_jw := top + row) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), width, 1)
            elif self.focused and i == self.selected:
                graphics.setColor(0xffffff)
                graphics.drawRect((_jw if (_jw := left - 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top - 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := width + 3) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := height + 3) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
# from javax.microedition.lcdui.Graphics import Graphics
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer


def _GDTitleMenu_EMPTY() -> object:
    return GDTitleMenu(False, False, [None] * (0), [0] * (0))

lazy_static(GDTitleMenu, "EMPTY", _GDTitleMenu_EMPTY)

