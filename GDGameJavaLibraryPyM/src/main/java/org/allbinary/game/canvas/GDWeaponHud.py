# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from java.lang.JavaRuntimeStatic import lazy_static


# Local weapon HUD. The firing behavior remains the source of ammunition counts. 
class GDWeaponHud:
    EMPTY: GDWeaponHud = None
    PANEL: int = 0x142231
    TEXT: int = 0xf3f6ff
    ACTIVE: int = 0x52dcff
    LOW: int = 0xff9455
    DISABLED: int = 0x405063
    FLASH_MILLIS: int = 120
    class Slot:

        def _init_fields(self) -> None:
            self.name: str = ""
            if "magazine" not in vars(self): self.magazine: int = 0
            if "capacity" not in vars(self): self.capacity: int = 0
            if "reserve" not in vars(self): self.reserve: int = 0
            if "locked" not in vars(self): self.locked: bool = False

        def __init__(self) -> None:
            __class__._init_fields(self)

    def _init_fields(self) -> None:
        from java.util.ArrayList import ArrayList
        self.slots: ArrayList[Slot] = ArrayList()
        if "hotkeys" not in vars(self): self.hotkeys: bool = False
        if "width" not in vars(self): self.width: int = 0
        if "height" not in vars(self): self.height: int = 0
        self.bounds: list[int] = [0] * (2)
        if "selected_field" not in vars(self): self.selected_field: int = 0
        self.changedFrame: int = -1
        self.lastInput: int = -1
        if "flashUntil" not in vars(self): self.flashUntil: int = 0
        if "flashColor" not in vars(self): self.flashColor: int = 0
        if "remaining" not in vars(self): self.remaining: float = 0.0
        if "duration" not in vars(self): self.duration: float = 0.0
    

    def __init__(self, width: int, height: int, hotkeys: bool) -> None:
        __class__._init_fields(self)
        self.width = width
        self.height = height
        self.hotkeys = hotkeys
    

    def setSlot(self, index: int, name: str, magazine: int, capacity: int, reserve: int, locked: bool) -> None:
        if index < 1 or index > 64:
            return
        while self.slots.size() < index:
            self.slots.add(GDWeaponHud.Slot())
        slot: Slot = self.slots.get((_jw if (_jw := index - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        slot.name = name
        slot.locked = locked
        GDWeaponHud.ammo_j4(slot, magazine, capacity, reserve)
            
        if self.selected_field == 0 and not (locked):
            self.selected_field = index
        self.bounds = [0] * (((((2 + self.slots.size() * 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        step: int = java_idiv(self.width, self.slots.size())
        for i in range(0, self.slots.size()):
            at: int = (_jw if (_jw := 2 + 4 * i) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            self.bounds[at] = (_jw if (_jw := step * i) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            self.bounds[at + 1] = java_idiv((_jw if (_jw := self.height * 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 3)
            self.bounds[at + 2] = (_jw if (_jw := step - 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            self.bounds[at + 3] = java_idiv(self.height, 3)
    

    @staticmethod
    def ammo_j4(slot: Slot, magazine: int, capacity: int, reserve: int) -> None:
        slot.capacity = max(1, capacity)
        slot.magazine = min(slot.capacity, magazine)
        slot.reserve = reserve
    

    def select(self, index: int, frame: long) -> None:
        if index < 1 or index > self.slots.size() or self.selected_field == index or self.slots.get((_jw if (_jw := index - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).locked:
            return
        self.selected_field = index
        self.changedFrame = frame
    

    def selected(self) -> int:
        return self.selected_field
    

    def changed(self, state: GDInstructionState, layer: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        frame: int = state.frameIndex()
        if self.lastInput != frame and state.layerVisible(layer.gdObject.gdLayerName):
            self.lastInput = frame
            hit: int = state.titleHit(layer, self.bounds)
            if hit >= 0:
                self.select((_jw if (_jw := hit + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), frame)
            elif self.hotkeys:
                if state.justPressed("q") and not (java_predicate(self.slots, "isEmpty")):
                    self.select((_jw if (_jw := java_irem(self.selected_field, self.slots.size()) + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), frame)
                for i in range(1, self.slots.size() + 1):
                    if state.justPressed("Num" + str(i)):
                        self.select(i, frame)
        return self.changedFrame == frame
    

    def ammo_j3(self, magazine: int, capacity: int, reserve: int) -> None:
        if self.selected_field > 0:
            GDWeaponHud.ammo_j4(self.slots.get((_jw if (_jw := self.selected_field - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), magazine, capacity, reserve)
            

    def ammo(self, *args):
        implementation = __class__.__dict__.get("ammo_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().ammo(*args)
    

    def reload(self, remaining: float, duration: float) -> None:
        self.remaining = java_fmax(0, remaining)
        self.duration = java_fmax(0, duration)
    

    def flash(self, now: long, empty: bool) -> None:
        self.flashUntil = (_jw if (_jw := now + GDWeaponHud.FLASH_MILLIS) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000)
        self.flashColor = (GDWeaponHud.LOW if empty else GDWeaponHud.TEXT)
    

    def paint(self, graphics: Graphics, x: int, y: int, now: long) -> None:
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from javax.microedition.lcdui.Graphics import Graphics
        if self.selected_field == 0:
            return
        slot: Slot = self.slots.get((_jw if (_jw := self.selected_field - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        color: int = graphics.getColor()
        accent: int = (self.flashColor if now < self.flashUntil else (GDWeaponHud.LOW if slot.magazine >= 0 and (_jw if (_jw := slot.magazine * 4) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) <= slot.capacity else GDWeaponHud.ACTIVE))
        GDSettingsDialog.box(graphics, x, y, self.width, self.height, GDWeaponHud.PANEL)
        label: str = ("Unlimited" if slot.magazine < 0 else str(slot.magazine) + " / " + java_str((("Unlimited" if slot.reserve < 0 else slot.reserve))))
        GDSettingsDialog.text(graphics, slot.name, (_jw if (_jw := x + 8) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + java_idiv(self.height, 6)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), GDWeaponHud.TEXT)
        GDSettingsDialog.text(graphics, label, (_jw if (_jw := x + 8) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + java_idiv((_jw if (_jw := self.height * 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 5)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), accent)
        fill: float = (java_fmax(0, 1.0 - (self.remaining / self.duration if self.duration else java_fdiv(self.remaining, self.duration))) if self.remaining > 0.0 and self.duration > 0.0 else (1 if slot.magazine < 0 else java_fdiv(float(slot.magazine), float(slot.capacity))))
        graphics.setColor((0xff000000 - 0x100000000) | accent)
        graphics.fillRect((_jw if (_jw := x + 8) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + java_idiv((_jw if (_jw := self.height * 11) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 20)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), java_d2i((float(((_jw if (_jw := self.width - 16) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * fill)), 4)
        for i in range(0, self.slots.size()):
            at: int = (_jw if (_jw := 2 + 4 * i) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            left: int = (_jw if (_jw := x + self.bounds[at]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            top: int = (_jw if (_jw := y + self.bounds[at + 1]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            w: int = self.bounds[at + 2]
            h: int = self.bounds[at + 3]
            GDSettingsDialog.box(graphics, left, top, w, h, (accent if self.selected_field == (_jw if (_jw := i + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) else GDWeaponHud.DISABLED))
            GDSettingsDialog.text(graphics, ("-" if self.slots.get(i).locked else java_str((_jw if (_jw := i + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))), (_jw if (_jw := left + java_idiv(w, 2) - 4) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + java_idiv(h, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (GDWeaponHud.PANEL if self.selected_field == (_jw if (_jw := i + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) else GDWeaponHud.TEXT))
        graphics.setColor(color)
# from java.util.ArrayList import ArrayList
# from javax.microedition.lcdui.Graphics import Graphics
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer


def _GDWeaponHud_EMPTY() -> object:
    return GDWeaponHud(0, 0, False)

lazy_static(GDWeaponHud, "EMPTY", _GDWeaponHud_EMPTY)

