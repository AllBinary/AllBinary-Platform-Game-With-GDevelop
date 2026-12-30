# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
import time
from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from java.lang.JavaRuntimeStatic import JavaSwitchBreak, JAVA_SWITCH_BREAK
from java.lang.JavaRuntimeStatic import lazy_static


# CharacterSelector carousel. The selected item is distinct from the currently focused card. 
class GDCharacterSelector:
    EMPTY: GDCharacterSelector = None
    class Card:

        def _init_fields(self) -> None:
            from org.allbinary.game.layer.GDWorldImage import GDWorldImage
            if "id" not in vars(self): self.id: str = None
            if "name" not in vars(self): self.name: str = None
            if "description" not in vars(self): self.description: str = None
            if "animation" not in vars(self): self.animation: str = None
            self.stats: list[int] = [0] * (3)
            self.images: list[GDWorldImage] = [None] * (0)
            if "locked" not in vars(self): self.locked: bool = False
            if "price" not in vars(self): self.price: int = 0
        

        def __init__(self, id: str, name: str, description: str, animation: str) -> None:
            __class__._init_fields(self)
            self.id = id
            self.name = name
            self.description = description
            self.animation = animation

    def _init_fields(self) -> None:
        from java.util.ArrayList import ArrayList
        self.cards: ArrayList[Card] = ArrayList()
        if "labels" not in vars(self): self.labels: list[str] = None
        if "bounds" not in vars(self): self.bounds: list[int] = None
        if "animations" not in vars(self): self.animations: list[list[str]] = None
        if "focused_field" not in vars(self): self.focused_field: int = 0
        self.selected_field: str = ""
        self.lockedChoice_field: str = ""
        self.selectedFrame: int = -1
        self.lockedFrame: int = -1
        self.inputFrame: int = -1
    

    def __init__(self, labels: list[str], bounds: list[int], animations: list[list[str]]) -> None:
        __class__._init_fields(self)
        self.labels = labels
        self.bounds = bounds
        self.animations = animations
    

    def reset(self) -> None:
        self.cards.clear()
        self.focused_field = 0
        self.selected_field = ""
        self.lockedChoice_field = ""
        self.selectedFrame = -1
        self.lockedFrame = -1
        self.inputFrame = -1
    

    def find(self, id: str) -> int:
        for index in range(0, self.cards.size()):
            if java_equals(id, self.cards.get(index).id):
                return index
        return -1
    

    # throws Exception
    def add(self, state: GDInstructionState, card: Card) -> None:
        from org.allbinary.game.layer.GDWorldImage import GDWorldImage
        for frames in self.animations:
            if len(frames) > 1 and java_equals(frames[0], card.animation):
                card.images = [None] * (((((len(frames) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                for i in range(1, len(frames)):
                    card.images.__setitem__(i - 1, state.worldImage(frames[i])[0])
                break
        index: int = self.find(card.id)
        if index < 0:
            self.cards.add(card)
        else:
            self.cards.set(index, card)
    

    def confirm(self, card: Card, frame: long) -> None:
        if card.locked:
            self.lockedChoice_field = card.id
            self.lockedFrame = frame
        else:
            self.selected_field = card.id
            self.selectedFrame = frame
    

    def input(self, state: GDInstructionState, layer: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        frame: int = state.frameIndex()
        if self.inputFrame == frame or java_predicate(self.cards, "isEmpty") or not (java_predicate(layer, "isVisible")):
            return
        self.inputFrame = frame
        hit: int = state.titleHit(layer, self.bounds)
        if hit == 0 or state.justPressed("Left") or state.justPressed("a"):
            self.focused_field = java_irem(((_jw if (_jw := self.focused_field + self.cards.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), self.cards.size())
        elif hit == 1 or state.justPressed("Right") or state.justPressed("d"):
            self.focused_field = java_irem(((_jw if (_jw := self.focused_field + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), self.cards.size())
        if hit == 2 or state.justPressed("Return") or state.justPressed("Space") or state.justPressed("NumpadReturn"):
            self.confirm(self.cards.get(self.focused_field), frame)
    

    # throws Exception
    def process(self, data: GDInstruction, layer: GDGameLayer, operation: str) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        frame: int = data.state.frameIndex()
        if java_equals("WasItemSelected", operation) or java_equals("WasLockedItemChosen", operation):
            self.input(data.state, layer)
            return (self.selectedFrame == frame if java_equals("WasItemSelected", operation) else self.lockedFrame == frame)
        id: str = data.text(data.p(1))
        if java_equals("AddItem", operation):
            self.add(data.state, GDCharacterSelector.Card(id, data.text(data.p(2)), data.text(data.p(3)), data.text(data.p(4))))
            return True
        index: int = self.find(id)
        if index < 0:
            return False
        card: Card = self.cards.get(index)
        switch_value = operation
        try:
            if switch_value in ("SetItemStats",):
                    for i in range(0, len(card.stats)):
                        card.stats.__setitem__(i, max(0, min(100, int(java_round(data.n((_jw if (_jw := i + 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))))))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("LockItem",):
                    card.locked = ("yes".lower() == str(data.p(2)).lower()) or ("true".lower() == str(data.p(2)).lower())
                    card.price = int(data.n(3))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("SelectItem",):
                    self.selected_field = id
                    self.focused_field = index
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("FocusItem",):
                    self.focused_field = index
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("ChooseItem",):
                    self.confirm(card, frame)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("IsItemLocked",):
                    return card.locked
            else:
                    return False
        except JavaSwitchBreak:
            pass
        return True
    

    def selected(self) -> str:
        return self.selected_field
    

    def lockedChoice(self) -> str:
        return self.lockedChoice_field
    

    def focused(self) -> str:
        return ("" if java_predicate(self.cards, "isEmpty") else self.cards.get(self.focused_field).id)
    

    @staticmethod
    def button(g: Graphics, bounds: list[int], index: int, x: int, y: int, label: str) -> None:
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from javax.microedition.lcdui.Graphics import Graphics
        start: int = (_jw if (_jw := 2 + index * 4) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        left: int = (_jw if (_jw := x + bounds[start]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        top: int = (_jw if (_jw := y + bounds[start + 1]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        width: int = bounds[start + 2]
        height: int = bounds[start + 3]
        GDSettingsDialog.box(g, left, top, width, height, 0x3967a0)
        GDSettingsDialog.center(g, label, (_jw if (_jw := left + java_idiv(width, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + java_idiv(height, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    

    def paint(self, g: Graphics, x: int, y: int) -> None:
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
        from org.allbinary.game.layer.GDWorldImage import GDWorldImage
        if java_predicate(self.cards, "isEmpty"):
            return
        original: Font = g.getFont()
        color: int = g.getColor()
        try:
            center: int = (_jw if (_jw := x + java_idiv(self.bounds[0], 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            GDSettingsDialog.box(g, x, y, self.bounds[0], self.bounds[1], 0x14263e)
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 32))
            GDSettingsDialog.center(g, self.labels[0], center, (_jw if (_jw := y + 66) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            for delta in range(-1, 1 + 1):
                if (delta if delta == -2147483648 else abs(delta)) >= self.cards.size():
                    continue
                card: Card = self.cards.get(math.floorMod((_jw if (_jw := self.focused_field + delta) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.cards.size()))
                mid: int = (_jw if (_jw := center + delta * 258) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                top: int = (_jw if (_jw := y + 128 + 28 * (delta if delta == -2147483648 else abs(delta))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                width: int = (268 if delta == 0 else 190)
                height: int = (362 if delta == 0 else 304)
                GDSettingsDialog.box(g, (_jw if (_jw := mid - java_idiv(width, 2) - 3) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top - 3) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := width + 6) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := height + 6) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (0xe9c064 if delta == 0 else 0x344869))
                GDSettingsDialog.box(g, (_jw if (_jw := mid - java_idiv(width, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), top, width, height, 0x223957)
                if len(card.images) > 0:
                    image: GDWorldImage = card.images[int(((java_divide(int(time.time() * 1000), 120)) % len(card.images)))]
                    size: int = (128 if delta == 0 else 92)
                    imageWidth: int = image.getSource().getWidth()
                    imageHeight: int = image.getSource().getHeight()
                    largest: int = max(1, max(imageWidth, imageHeight))
                    w: int = java_idiv((_jw if (_jw := imageWidth * size) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), largest)
                    h: int = java_idiv((_jw if (_jw := imageHeight * size) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), largest)
                    image.draw(g, (_jw if (_jw := mid - java_idiv(w, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + 20 + java_idiv(((_jw if (_jw := size - h) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0, w, h)
                g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 21))
                GDSettingsDialog.center(g, card.name, mid, (_jw if (_jw := top + height - 176) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 15))
                GDSettingsDialog.center(g, card.description, mid, (_jw if (_jw := top + height - 148) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                for i in range(0, len(card.stats)):
                    row: int = (_jw if (_jw := top + height - 112 + 27 * i) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    start: int = (_jw if (_jw := mid - java_idiv(width, 2) + 82) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    GDSettingsDialog.center(g, self.labels[i + 1], (_jw if (_jw := mid - java_idiv(width, 2) + 44) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), row)
                    GDSettingsDialog.box(g, start, (_jw if (_jw := row - 5) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := width - 100) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 10, 0x14263e)
                    GDSettingsDialog.box(g, start, (_jw if (_jw := row - 5) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), java_idiv((_jw if (_jw := (width - 100) * card.stats[i]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 100), 10, 0x50d6bc)
                if card.locked or java_equals(self.selected_field, card.id):
                    GDSettingsDialog.center(g, ((self.labels[6] if self.labels[6] is not None else "null") + " " + str(card.price) if card.locked else self.labels[5]), mid, (_jw if (_jw := top + height - 24) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 23))
            GDCharacterSelector.button(g, self.bounds, 0, x, y, "<")
            GDCharacterSelector.button(g, self.bounds, 1, x, y, ">")
            GDCharacterSelector.button(g, self.bounds, 2, x, y, (self.labels[6] if self.cards.get(self.focused_field).locked else self.labels[4]))
        finally:
            g.setFont(original)
            g.setColor(color)
# from java.util.ArrayList import ArrayList
# from javax.microedition.lcdui.Font import Font
# from javax.microedition.lcdui.Graphics import Graphics
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layer.GDWorldImage import GDWorldImage


def _GDCharacterSelector_EMPTY() -> object:
    return GDCharacterSelector([None] * (0), [0] * (0), [None] * (0))

lazy_static(GDCharacterSelector, "EMPTY", _GDCharacterSelector_EMPTY)

