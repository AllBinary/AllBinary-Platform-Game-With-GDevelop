# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from java.lang.JavaRuntimeStatic import lazy_static


# Upgrade picker cards, selection and rerolls for layouts using the GDevelop custom object. 
class GDUpgradePicker:
    EMPTY: GDUpgradePicker = None
    class Card:

        def _init_fields(self) -> None:
            if "id" not in vars(self): self.id: str = None
            if "title" not in vars(self): self.title: str = None
            if "description" not in vars(self): self.description: str = None
            if "icon" not in vars(self): self.icon: str = None
            if "rarity" not in vars(self): self.rarity: str = None
            if "badge" not in vars(self): self.badge: str = None
            if "stat" not in vars(self): self.stat: str = None
        

        def __init__(self, id: str, title: str, description: str, icon: str, rarity: str, badge: str, stat: str) -> None:
            __class__._init_fields(self)
            self.id = id
            self.title = title
            self.description = description
            self.icon = icon
            self.rarity = rarity
            self.badge = badge
            self.stat = stat
        

        def color(self) -> int:
            if ("Legendary".lower() == str(self.rarity).lower()):
                return 0xffbd42
            if ("Epic".lower() == str(self.rarity).lower()):
                return 0xc48aff
            if ("Rare".lower() == str(self.rarity).lower()):
                return 0x61c9ff
            return 0x7be3b2

    def _init_fields(self) -> None:
        from java.util.ArrayList import ArrayList
        self.cards: ArrayList[Card] = ArrayList()
        if "originalTitle" not in vars(self): self.originalTitle: str = None
        if "originalSubtitle" not in vars(self): self.originalSubtitle: str = None
        if "originalRerollText" not in vars(self): self.originalRerollText: str = None
        if "originalCount" not in vars(self): self.originalCount: int = 0
        if "spacing" not in vars(self): self.spacing: int = 0
        if "pause" not in vars(self): self.pause: bool = False
        if "darken" not in vars(self): self.darken: bool = False
        if "escape" not in vars(self): self.escape: bool = False
        self.lastFrame: int = -1
        self.pickedFrame: int = -1
        self.rerollFrame: int = -1
        self.picked_field: str = ""
        if "focused" not in vars(self): self.focused: int = 0
        self.bounds: list[int] = [0] * (0)
        if "opened" not in vars(self): self.opened: bool = False
        self.previousScale: float = 1.0
        if "title" not in vars(self): self.title: str = None
        if "subtitle" not in vars(self): self.subtitle: str = None
        if "rerollText" not in vars(self): self.rerollText: str = None
        if "rerolls" not in vars(self): self.rerolls: int = 0
    

    def __init__(self, title: str, subtitle: str, rerollText: str, rerolls: int, spacing: int, pause: bool, darken: bool, escape: bool) -> None:
        __class__._init_fields(self)
        self.originalTitle = title
        self.originalSubtitle = subtitle
        self.originalRerollText = rerollText
        self.originalCount = max(0, rerolls)
        self.spacing = max(0, spacing)
        self.pause = pause
        self.darken = darken
        self.escape = escape
        self.reset()
    

    def reset(self) -> None:
        self.clear()
        self.title = self.originalTitle
        self.subtitle = self.originalSubtitle
        self.rerollText = self.originalRerollText
        self.rerolls = self.originalCount
        self.opened = False
        self.lastFrame = -1
        self.pickedFrame = -1
        self.rerollFrame = -1
        self.picked_field = ""
    

    def clear(self) -> None:
        self.cards.clear()
        self.focused = 0
        self.bounds = [0] * (0)
    

    def add(self, id: str, title: str, description: str, icon: str, rarity: str, badge: str, stat: str) -> None:
        self.cards.add(GDUpgradePicker.Card(id, title, description, icon, rarity, badge, stat))
    

    def count(self) -> int:
        return self.cards.size()
    

    def isOpen(self) -> bool:
        return self.opened
    

    def rerolled(self, frame: long) -> bool:
        return self.rerollFrame == frame
    

    def wasPicked(self, frame: long) -> bool:
        return self.pickedFrame == frame
    

    def picked(self, frame: long, id: str) -> bool:
        return self.wasPicked(frame) and java_equals(self.picked_field, id)
    

    def open(self, state: GDInstructionState) -> None:
        if not (self.opened) and self.pause:
            self.previousScale = state.timeScale
            state.timeScale = 0.0
        self.opened = True
        self.lastFrame = state.frameIndex()
        self.focused = 0
    

    def close(self, state: GDInstructionState) -> None:
        if self.opened and self.pause:
            state.timeScale = self.previousScale
        self.opened = False
    

    def layout(self, width: int, height: int) -> None:
        count: int = self.cards.size()
        length: int = (_jw if (_jw := 2 + 4 * (count + 1)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if len(self.bounds) == length and self.bounds[0] == width and self.bounds[1] == height:
            return
        self.bounds = [0] * (length)
        self.bounds[0] = width
        self.bounds[1] = height
        gap: int = min(self.spacing, java_idiv(width, ((_jw if (_jw := 3 * (count + 1)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
        cardWidth: int = java_idiv(((_jw if (_jw := width - (count + 1) * gap) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), max(1, count))
        for i in range(0, count):
            start: int = (_jw if (_jw := 2 + 4 * i) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            self.bounds[start] = (_jw if (_jw := gap + i * (cardWidth + gap)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            self.bounds[start + 1] = java_idiv(height, 5)
            self.bounds[start + 2] = cardWidth
            self.bounds[start + 3] = java_idiv((_jw if (_jw := height * 3) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 5)
        self.bounds[length - 4] = java_idiv(width, 3)
        self.bounds[length - 3] = java_idiv((_jw if (_jw := height * 5) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 6)
        self.bounds[length - 2] = java_idiv(width, 3)
        self.bounds[length - 1] = java_idiv(height, 8)
    

    def input(self, state: GDInstructionState, layer: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        frame: int = state.frameIndex()
        if not (self.opened) or self.lastFrame == frame or java_predicate(self.cards, "isEmpty") or not (java_predicate(layer, "isVisible")):
            return
        self.lastFrame = frame
        self.layout(layer.gdObject.width, layer.gdObject.height)
        hit: int = state.titleHit(layer, self.bounds)
        count: int = self.cards.size()
        if self.escape and state.justPressed("Escape"):
            self.close(state)
            return
        selection: int = hit
        if selection < 0:
            for i in range(0, min(4, count)):
                if state.justPressed("Num" + str(((_jw if (_jw := i + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))):
                    selection = i
                    break
        if self.rerolls > 0 and (hit == count or (selection < 0 and state.justPressed("r"))):
            self.rerolls = self.rerolls - 1 if self.rerolls != -2147483648 else 2147483647
            self.rerollFrame = frame
            return
        if selection < 0:
            if state.justPressed("Right") or state.justPressed("d"):
                self.focused = java_irem(((_jw if (_jw := self.focused + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), count)
            elif state.justPressed("Left") or state.justPressed("a"):
                self.focused = java_irem(((_jw if (_jw := self.focused + count - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), count)
            if state.justPressed("Space") or state.justPressed("Return"):
                selection = self.focused
        if selection >= 0 and selection < count:
            self.picked_field = self.cards.get(selection).id
            self.pickedFrame = frame
            self.close(state)
    

    @staticmethod
    def description(graphics: Graphics, text: str, center: int, y: int, width: int) -> None:
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from javax.microedition.lcdui.Font import Font
        from javax.microedition.lcdui.Graphics import Graphics
        font: Font = graphics.getFont()
        start: int = 0
        row = 0
        while row < 3 and start < len(text):
            end: int = len(text)
            while end > (_jw if (_jw := start + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) and font.stringWidth(java_substring(text, start, end)) > width:
                end = end - 1 if end != -2147483648 else 2147483647
            if end < len(text):
                space: int = java_last_index_of(text, ' ', end)
                if space > start:
                    end = space
            GDSettingsDialog.center(graphics, java_substring(text, start, end), center, y + row * font.getHeight())
            start = end
            while start < len(text) and text[start] == ' ':
                start = start + 1 if start != 2147483647 else -2147483648
            row += 1
    

    def paint(self, graphics: Graphics, x: int, y: int, width: int, height: int) -> None:
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from javax.microedition.lcdui.Font import Font
        from javax.microedition.lcdui.Graphics import Graphics
        if not (self.opened) or width <= 0 or height <= 0:
            return
        self.layout(width, height)
        font: Font = graphics.getFont()
        color: int = graphics.getColor()
        try:
            if self.darken:
                GDSettingsDialog.box(graphics, x, y, width, height, 0x141a30)
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, max(12, java_idiv(height, 16))))
            GDSettingsDialog.center(graphics, self.title, (_jw if (_jw := x + java_idiv(width, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + java_idiv(height, 15)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            regular: Font = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, max(10, java_idiv(height, 30)))
            graphics.setFont(regular)
            GDSettingsDialog.center(graphics, self.subtitle, (_jw if (_jw := x + java_idiv(width, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + java_idiv(height, 7)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            for i in range(0, self.cards.size()):
                card: Card = self.cards.get(i)
                offset: int = (_jw if (_jw := 2 + 4 * i) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                left: int = (_jw if (_jw := x + self.bounds[offset]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                top: int = (_jw if (_jw := y + self.bounds[offset + 1]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                w: int = self.bounds[offset + 2]
                h: int = self.bounds[offset + 3]
                center: int = (_jw if (_jw := left + java_idiv(w, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                GDSettingsDialog.box(graphics, left, top, w, h, (0xffffff if i == self.focused else card.color()))
                GDSettingsDialog.box(graphics, (_jw if (_jw := left + 4) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + 4) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := w - 8) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := h - 8) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (0x394575 if i == self.focused else 0x283253))
                GDSettingsDialog.text(graphics, str(((_jw if (_jw := i + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + "  " + (card.rarity if card.rarity is not None else "null"), (_jw if (_jw := left + 14) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + java_idiv(h, 10)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), card.color())
                GDSettingsDialog.center(graphics, card.badge, center, (_jw if (_jw := top + java_idiv(h, 4)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, max(11, min(java_idiv(w, 10), java_idiv(h, 13)))))
                GDSettingsDialog.center(graphics, card.title, center, (_jw if (_jw := top + java_idiv((_jw if (_jw := h * 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 5)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                graphics.setFont(regular)
                GDUpgradePicker.description(graphics, card.description, center, (_jw if (_jw := top + java_idiv((_jw if (_jw := h * 11) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 20)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := w - 26) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                GDSettingsDialog.center(graphics, card.stat, center, (_jw if (_jw := top + java_idiv((_jw if (_jw := h * 7) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 8)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            button: int = (_jw if (_jw := len(self.bounds) - 4) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            GDSettingsDialog.box(graphics, (_jw if (_jw := x + self.bounds[button]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + self.bounds[button + 1]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.bounds[button + 2], self.bounds[button + 3], (0x395d90 if self.rerolls > 0 else 0x3e4353))
            GDSettingsDialog.center(graphics, (self.rerollText if self.rerollText is not None else "null") + " (" + str(self.rerolls) + ")", (_jw if (_jw := x + java_idiv(width, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + self.bounds[button + 1] + java_idiv(self.bounds[button + 3], 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        finally:
            graphics.setFont(font)
            graphics.setColor(color)
# from java.util.ArrayList import ArrayList
# from javax.microedition.lcdui.Font import Font
# from javax.microedition.lcdui.Graphics import Graphics
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer


def _GDUpgradePicker_EMPTY() -> object:
    return GDUpgradePicker("", "", "", 0, 0, False, False, False)

lazy_static(GDUpgradePicker, "EMPTY", _GDUpgradePicker_EMPTY)

