# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
import time
from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from java.lang.JavaRuntimeStatic import JavaSwitchBreak, JAVA_SWITCH_BREAK
from java.lang.JavaRuntimeStatic import lazy_static


# Shared state of the objective, inventory and pause panels in a scene. 
class GDQuestUI:
    class Task:

        def _init_fields(self) -> None:
            if "title" not in vars(self): self.title: str = None
            if "target" not in vars(self): self.target: int = 0
            if "reward" not in vars(self): self.reward: int = 0
            if "progress" not in vars(self): self.progress: int = 0
            if "claimed" not in vars(self): self.claimed: bool = False
        

        def __init__(self, title: str, target: int, reward: int) -> None:
            __class__._init_fields(self)
            self.title = title
            self.target = max(1, target)
            self.reward = reward
    class Item:

        def _init_fields(self) -> None:
            if "name" not in vars(self): self.name: str = None
            if "consumable" not in vars(self): self.consumable: bool = False
            if "count" not in vars(self): self.count: int = 0
            if "equipped" not in vars(self): self.equipped: bool = False
        

        def __init__(self, name: str, consumable: bool) -> None:
            __class__._init_fields(self)
            self.name = name
            self.consumable = consumable
    class Panel:
        EMPTY: Panel = None

        def _init_fields(self) -> None:
            from java.util.LinkedHashMap import LinkedHashMap
            if "ui" not in vars(self): self.ui: GDQuestUI = None
            if "type_" not in vars(self): self.type_: str = None
            if "title" not in vars(self): self.title: str = None
            if "inventory" not in vars(self): self.inventory: str = None
            if "width" not in vars(self): self.width: int = 0
            if "height" not in vars(self): self.height: int = 0
            self.tasks: LinkedHashMap[str, Task] = LinkedHashMap()
            if "opened" not in vars(self): self.opened: bool = False
            self.interactive: bool = True
            self.closed: int = -1
            self.used: int = -1
            self.claimed: int = -1
            self.sampled: int = -1
            self.banner: str = ""
            if "until" not in vars(self): self.until: int = 0
            self.previousScale: float = 1.0
            if "markerX" not in vars(self): self.markerX: int = 0
            if "markerY" not in vars(self): self.markerY: int = 0
            if "pointing" not in vars(self): self.pointing: bool = False
        

        def __init__(self, ui: GDQuestUI, type_: str, title: str, inventory: str, width: int, height: int) -> None:
            __class__._init_fields(self)
            self.ui = ui
            self.type_ = type_
            self.title = title
            self.inventory = inventory
            self.width = width
            self.height = height
        

        def show(self, state: GDInstructionState, open: bool) -> None:
            if self.opened == open:
                return
            if java_equals("PauseDialog", self.type_):
                if open:
                    self.previousScale = state.timeScale
                state.timeScale = (0 if open else self.previousScale)
            self.opened = open
            if not (open):
                self.closed = state.frameIndex()
        

        # throws Exception
        def input(self, data: GDInstruction, layer: GDGameLayer) -> None:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            state: GDInstructionState = data.state
            frame: int = state.frameIndex()
            if frame == self.sampled:
                return
            self.sampled = frame
            if self.opened and state.justPressed("Escape") and not (java_equals("PauseDialog", self.type_)):
                self.show(state, False)
            if not (self.opened) and not (java_equals("InventoryBar", self.type_)):
                return
            if java_equals("MissionsDialog", self.type_):
                row: int = 0
                for task in self.tasks.values():
                    if not (task.claimed) and task.progress >= task.target and state.titleHit(layer, [self.width, self.height, 12, ((((54 + row * 44) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((self.width - 24) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 40]) == 0:
                        self.claimed = frame
                        task.claimed = True
                        data.variables.set(layer.gdObject, "ClaimedAmount", task.reward)
                    row = row + 1 if row != 2147483647 else -2147483648
            elif java_equals("PauseDialog", self.type_):
                if state.titleHit(layer, [self.width, self.height, 0, 50, self.width, ((((self.height - 50) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) == 0:
                    self.show(state, False)
            elif self.interactive:
                slot: int = 0
                for key in self.ui.items.keySet():
                    item: Item = self.ui.items.get(key)
                    if item.count < 1:
                        continue
                    bar: bool = java_equals("InventoryBar", self.type_)
                    x: int = ((_jw if (_jw := slot * 84) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if bar else 12)
                    y: int = (8 if bar else (_jw if (_jw := 54 + slot * 44) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    w: int = (80 if bar else (_jw if (_jw := self.width - 24) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if item.consumable and (state.justPressed("Num" + str(((_jw if (_jw := slot + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) or state.titleHit(layer, [self.width, self.height, x, y, w, (88 if bar else 40)]) == 0):
                        self.ui.quantity(data, self.inventory, key, (_jw if (_jw := item.count - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        self.used = frame
                        break
                    slot = slot + 1 if slot != 2147483647 else -2147483648
        

        # throws Exception
        def process(self, data: GDInstruction, layer: GDGameLayer, op: str) -> bool:
            from java.util.ArrayList import ArrayList
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            state: GDInstructionState = data.state
            self.input(data, layer)
            switch_value = op
            try:
                if switch_value in ("IsOpen",):
                        return self.opened
                elif switch_value in ("WasClosed",):
                        return self.closed == state.frameIndex()
                elif switch_value in ("WasItemUsed",):
                        return self.used == state.frameIndex()
                elif switch_value in ("WasRewardClaimed",):
                        return self.claimed == state.frameIndex()
                elif switch_value in ("Toggle",):
                        self.show(state, not (self.opened))
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("Open",):
                        self.show(state, True)
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("Close",):
                        self.show(state, False)
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("SetInteractive",):
                        self.interactive = ("yes".lower() == str(data.p(1)).lower())
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("StartMission",):
                        self.banner = (_js if (_js := data.text(data.p(1))) is not None else "null") + "  -  " + (_js if (_js := data.text(data.p(2))) is not None else "null")
                        self.until = int(time.time() * 1000) + 4000
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("CompleteMission",):
                        self.banner = "Mission complete!"
                        self.until = int(time.time() * 1000) + 4000
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("AddMission", "AddObjective"):
                        mission: bool = java_equals(op, "AddMission")
                        self.tasks.put(data.text(data.p(1)), GDQuestUI.Task(data.text(data.p(2)), int(data.n((4 if mission else 3))), (int(data.n(5)) if mission else 0)))
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("AddObjectiveProgress", "CompleteObjective", "SetMissionProgress", "AddMissionProgress"):
                        task: Task = self.tasks.get(data.text(data.p(1)))
                        if task is None:
                            return False
                        if java_equals(op, "CompleteObjective"):
                            task.progress = task.target
                        elif java_equals(op, "SetMissionProgress"):
                            task.progress = int(data.n(2))
                        else:
                            task.progress = (_jw if (_jw := task.progress + int(data.n(2))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("PointToObject",):
                        targets: ArrayList[GDGameLayer] = ArrayList()
                        data.collect(data.p(2), targets)
                        self.pointing = not (java_predicate(targets, "isEmpty"))
                        if self.pointing:
                            self.markerX = targets.get(0).gdObject.CenterX()
                            self.markerY = targets.get(0).gdObject.Y() - 16
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("ClearTarget",):
                        self.pointing = False
                        raise JAVA_SWITCH_BREAK
                else:
                        return False
            except JavaSwitchBreak:
                pass
            return True
        

        def paint(self, graphics: Graphics, x: int, y: int) -> None:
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
            if self.type_.endswith("Dialog") and not (self.opened):
                return
            oldFont: Font = graphics.getFont()
            oldColor: int = graphics.getColor()
            try:
                graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 16))
                if java_equals(self.type_, "ObjectiveMarker"):
                    if self.pointing:
                        GDSettingsDialog.center(graphics, "V", self.markerX, self.markerY)
                    return
                if java_equals(self.type_, "MissionBanner"):
                    if int(time.time() * 1000) < self.until:
                        GDSettingsDialog.box(graphics, x, y, self.width, 46, 0x263e5b)
                        GDSettingsDialog.center(graphics, self.banner, (_jw if (_jw := x + java_idiv(self.width, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + 23) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    return
                GDSettingsDialog.box(graphics, x, y, self.width, self.height, 0x162840)
                GDSettingsDialog.center(graphics, self.title, (_jw if (_jw := x + java_idiv(self.width, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + 18) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if java_equals(self.type_, "PauseDialog"):
                    GDSettingsDialog.center(graphics, "Resume", (_jw if (_jw := x + java_idiv(self.width, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + java_idiv(self.height, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                elif self.type_.startswith("Inventory"):
                    slot: int = 0
                    for item in self.ui.items.values():
                        if item.count < 1:
                            continue
                        bar: bool = java_equals(self.type_, "InventoryBar")
                        left: int = ((_jw if (_jw := x + slot * 84 + 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if bar else (_jw if (_jw := x + 12) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        top: int = ((_jw if (_jw := y + 10) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if bar else (_jw if (_jw := y + 54 + slot * 44) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        w: int = (80 if bar else (_jw if (_jw := self.width - 24) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        GDSettingsDialog.box(graphics, left, top, w, (86 if bar else 40), (0x236e72 if item.equipped else 0x34516c))
                        GDSettingsDialog.center(graphics, item.name, (_jw if (_jw := left + java_idiv(w, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + ((26 if bar else 20))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        if bar:
                            GDSettingsDialog.center(graphics, "x" + str(item.count), (_jw if (_jw := left + java_idiv(w, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + 60) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        slot = slot + 1 if slot != 2147483647 else -2147483648
                else:
                    row: int = 0
                    for task in self.tasks.values():
                        progress: str = str(min(task.progress, task.target)) + " / " + str(task.target)
                        done: bool = task.progress >= task.target
                        claim: bool = not (task.claimed) and done and task.reward > 0
                        GDSettingsDialog.text(graphics, (task.title if task.title is not None else "null") + "   " + java_str((("Claim " + str(task.reward) if claim else progress))), (_jw if (_jw := x + 15) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + (((_jw if (_jw := 74 + 44 * row) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if self.opened else (_jw if (_jw := 45 + 25 * row) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (0x8ce6aa if done else 0xe4edf4))
                        row = row + 1 if row != 2147483647 else -2147483648
            finally:
                graphics.setFont(oldFont)
                graphics.setColor(oldColor)

    def _init_fields(self) -> None:
        from java.util.LinkedHashMap import LinkedHashMap
        self.items: LinkedHashMap[str, Item] = LinkedHashMap()
        if "enabled" not in vars(self): self.enabled: bool = False

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    def panel(self, type_: str, title: str, inventory: str, w: int, h: int) -> Panel:
        self.enabled = True
        return GDQuestUI.Panel(self, type_, title, inventory, w, h)
    

    def reset(self) -> None:
        self.items.clear()
        self.enabled = False
    

    # throws Exception
    def quantity(self, data: GDInstruction, inventory: str, id: str, count: int) -> None:
        if not (self.items.containsKey(id)):
            self.items.put(id, GDQuestUI.Item(id, False))
        total: int = max(0, count)
        self.items.get(id).count = total
        data.variables.set(data.scene, "Inventories." + (inventory if inventory is not None else "null") + "." + (id if id is not None else "null") + ".Count", total)
    

    # throws Exception
    def process(self, data: GDInstruction, instruction: str) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if java_equals("InventoryUI::DefineItem", instruction):
            self.items.put(data.text(data.p(1)), GDQuestUI.Item(data.text(data.p(2)), java_equals("Consumable", data.text(data.p(5)))))
            return True
        if java_equals("Inventories::SetItemCount", instruction):
            self.quantity(data, data.text(data.p(3)), data.text(data.p(4)), int(data.n(2)))
            return True
        if java_equals("InventoryUI::AddItems", instruction) or java_equals("Inventories::RemoveItem", instruction):
            id: str = data.text(data.p(2))
            current: int = (self.items.get(id).count if self.items.containsKey(id) else 0)
            self.quantity(data, data.text(data.p(1)), id, (_jw if (_jw := current + ((-1 if instruction.endswith("RemoveItem") else int(data.n(3))))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            return True
        if java_equals("Inventories::SetIsItemEquipped", instruction):
            item: Item = self.items.get(data.text(data.p(2)))
            if item is None:
                return False
            item.equipped = ("yes".lower() == str(data.p(3)).lower())
            return True
        data.collect(data.p(0), data.selection)
        accepted: bool = False
        operation: str = java_substring(instruction, instruction.rfind("::") + 2)
        for layer in data.selection:
            if layer.questPanel is not GDQuestUI.Panel.EMPTY:
                accepted |= layer.questPanel.process(data, layer, operation)
        return accepted
# from java.util.ArrayList import ArrayList
# from java.util.LinkedHashMap import LinkedHashMap
# from javax.microedition.lcdui.Font import Font
# from javax.microedition.lcdui.Graphics import Graphics
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer


def _GDQuestUI_Panel_EMPTY() -> object:
    return GDQuestUI.Panel(GDQuestUI(), "", "", "", 0, 0)

lazy_static(GDQuestUI.Panel, "EMPTY", _GDQuestUI_Panel_EMPTY)

