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


# Original dialog bounds and labels, shared settings by storage name. 
class GDSettingsDialog:
    EMPTY: GDSettingsDialog = None
    SLIDER: int = 0
    TOGGLE: int = 1
    CHOICE: int = 2
    class Values:

        def _init_fields(self) -> None:
            from java.util.HashMap import HashMap
            self.settings: HashMap[str, Item] = HashMap()
            self.active: str = ""
            if "client" not in vars(self): self.client: AbeClientInformationInterface = None

        def __init__(self) -> None:
            __class__._init_fields(self)
        

        def bind(self, client: AbeClientInformationInterface) -> None:
            from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
            self.client = client
        

        def clear(self) -> None:
            self.settings.clear()
            self.active = ""
        

        # throws Exception
        def register(self, state: GDInstructionState, dialog: GDSettingsDialog, item: Item) -> Item:
            from org.json.me.JSONObject import JSONObject
            self.active = dialog.storage
            key: str = (self.active if self.active is not None else "null") + "/" + (item.id if item.id is not None else "null")
            if self.settings.containsKey(key):
                return self.settings.get(key)
            if dialog.save and not (java_predicate(self.active, "isEmpty")):
                record: JSONObject = state.load(self.active, self.client, True)
                if record.has(item.id):
                    entry: object = record.get(item.id)
                    number: object = ((entry).get("value") if isinstance(entry, JSONObject) else entry)
                    item.assign(float(str(number)))
            self.settings.put(key, item)
            return item
        

        # throws Exception
        def write(self, state: GDInstructionState, dialog: GDSettingsDialog, item: Item) -> None:
            self.active = dialog.storage
            if dialog.save and not (java_predicate(self.active, "isEmpty")):
                state.storeValue(self.active, state.load(self.active, self.client, False), item.id, item.value, self.client)
        

        def number(self, id: str) -> float:
            key: str = (self.active if self.active is not None else "null") + "/" + (id if id is not None else "null")
            return (self.settings.get(key).value if self.settings.containsKey(key) else 0)
        

        def label(self, id: str) -> str:
            key: str = (self.active if self.active is not None else "null") + "/" + (id if id is not None else "null")
            return (self.settings.get(key).label() if self.settings.containsKey(key) else "")
    class Item:

        def _init_fields(self) -> None:
            if "kind" not in vars(self): self.kind: int = 0
            if "id" not in vars(self): self.id: str = None
            if "low" not in vars(self): self.low: float = 0.0
            if "high" not in vars(self): self.high: float = 0.0
            if "step" not in vars(self): self.step: float = 0.0
            if "initial" not in vars(self): self.initial: float = 0.0
            if "choices" not in vars(self): self.choices: list[str] = None
            if "suffix" not in vars(self): self.suffix: str = None
            if "value" not in vars(self): self.value: float = 0.0
        

        def __init__(self, kind: int, id: str, low: float, high: float, step: float, initial: float, choices: list[str], suffix: str) -> None:
            __class__._init_fields(self)
            self.kind = kind
            self.id = id
            self.low = low
            self.high = java_fmax(low, high)
            self.step = (step if step > 0.0 else 1)
            self.initial = initial
            self.choices = choices
            self.suffix = suffix
            self.assign(initial)
        

        def assign(self, requested: float) -> None:
            snapped: float = self.low + float(java_round(((requested - self.low) / self.step if self.step else java_fdiv((requested - self.low), self.step)))) * self.step
            self.value = java_fmax(self.low, java_fmin(self.high, float(java_round(snapped * 1000000.0)) / 1000000.0))
        

        def label(self) -> str:
            if self.kind == GDSettingsDialog.TOGGLE:
                return ("On" if self.value >= 0.5 else "Off")
            if self.kind == GDSettingsDialog.CHOICE and len(self.choices) > 0:
                return java_trim(self.choices[java_d2i(self.value)])
            return java_str(((str(java_d2l(self.value)) if self.value == float(java_d2l(self.value)) else java_double_str(self.value)))) + (self.suffix if self.suffix is not None else "null")
    class Row:

        def _init_fields(self) -> None:
            if "item" not in vars(self): self.item: Item = None
            if "caption" not in vars(self): self.caption: str = None
            if "category" not in vars(self): self.category: str = None
            self.description: str = ""
        

        def __init__(self, item: Item, caption: str, category: str) -> None:
            __class__._init_fields(self)
            self.item = item
            self.caption = caption
            self.category = category

    def _init_fields(self) -> None:
        from java.util.ArrayList import ArrayList
        if "pause" not in vars(self): self.pause: bool = False
        if "freeze" not in vars(self): self.freeze: bool = False
        if "save" not in vars(self): self.save: bool = False
        if "closeOnEscape" not in vars(self): self.closeOnEscape: bool = False
        if "title" not in vars(self): self.title: str = None
        if "storage" not in vars(self): self.storage: str = None
        if "resetLabel" not in vars(self): self.resetLabel: str = None
        if "bounds" not in vars(self): self.bounds: list[int] = None
        if "buttons" not in vars(self): self.buttons: list[str] = None
        self.rows: ArrayList[Row] = ArrayList()
        self.categories: ArrayList[str] = ArrayList()
        if "page_field" not in vars(self): self.page_field: int = 0
        if "selection" not in vars(self): self.selection: int = 0
        if "first" not in vars(self): self.first: int = 0
        self.previousScale: float = 1.0
        self.lastInput: int = -1
        self.changed_field: int = -1
        self.moved_field: int = -1
        self.closed: int = -1
        self.clicked_field: str = ""
    

    def __init__(self, pause: bool, freeze: bool, save: bool, closeOnEscape: bool, title: str, storage: str, resetLabel: str, bounds: list[int], buttons: list[str]) -> None:
        __class__._init_fields(self)
        self.pause = pause
        self.freeze = freeze
        self.save = save
        self.closeOnEscape = closeOnEscape
        self.title = title
        self.storage = storage
        self.resetLabel = resetLabel
        self.bounds = bounds
        self.buttons = buttons
    

    # throws Exception
    def add(self, state: GDInstructionState, item: Item, caption: str, category: str) -> None:
        for row in self.rows:
            if java_equals(row.item.id, item.id):
                return
        shared: Item = state.dialogs.register(state, self, item)
        self.rows.add(GDSettingsDialog.Row(shared, caption, category))
        if not (self.categories.contains(category)):
            self.categories.add(category)
    

    # throws Exception
    def slider(self, state: GDInstructionState, id: str, label: str, low: float, high: float, initial: float, step: float, suffix: str, group: str) -> None:
        self.add(state, GDSettingsDialog.Item(GDSettingsDialog.SLIDER, id, low, high, step, initial, [None] * (0), suffix), label, group)
    

    # throws Exception
    def toggle(self, state: GDInstructionState, id: str, label: str, on: bool, group: str) -> None:
        self.add(state, GDSettingsDialog.Item(GDSettingsDialog.TOGGLE, id, 0.0, 1.0, 1.0, float((1 if on else 0)), [None] * (0), ""), label, group)
    

    # throws Exception
    def choice(self, state: GDInstructionState, id: str, label: str, values: str, initial: int, group: str) -> None:
        options: list[str] = java_split(values, ",")
        self.add(state, GDSettingsDialog.Item(GDSettingsDialog.CHOICE, id, 0.0, float((_jw if (_jw := len(options) - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 1.0, float(initial), options, ""), label, group)
    

    def describe(self, id: str, text: str) -> None:
        for row in self.rows:
            if java_equals(row.item.id, id):
                row.description = text
    

    def reset(self, layer: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.rows.clear()
        self.categories.clear()
        self.lastInput = -1
        self.closed = -1
        self.moved_field = -1
        self.changed_field = -1
        self.clicked_field = ""
        layer.setVisible(False)
    

    def open(self, state: GDInstructionState, layer: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (java_predicate(layer, "isVisible")) and self.freeze:
            self.previousScale = state.timeScale
            state.timeScale = 0.0
        if not (self.pause):
            state.dialogs.active = self.storage
        self.page_field = 0
        self.selection = 0
        self.first = 0
        self.lastInput = state.frameIndex()
        self.closed = -1
        self.clicked_field = ""
        layer.setVisible(True)
    

    def close(self, state: GDInstructionState, layer: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if self.freeze:
            state.timeScale = self.previousScale
        self.closed = state.frameIndex()
        layer.setVisible(False)
    

    def page(self) -> int:
        return self.page_field
    

    def rowCount(self) -> int:
        return self.rows.size()
    

    def wasClosed(self, frame: long) -> bool:
        return self.closed == frame
    

    def moved(self, frame: long) -> bool:
        return self.moved_field == frame
    

    def changed(self, frame: long) -> bool:
        return self.changed_field == frame
    

    def clicked(self, name: str) -> bool:
        return not (java_predicate(name, "isEmpty")) and (self.clicked_field.lower() == str(name).lower())
    

    def count(self) -> int:
        if self.pause:
            return len(self.buttons)
        if java_predicate(self.categories, "isEmpty"):
            return 0
        count: int = 0
        category: str = self.categories.get(self.page_field)
        for row in self.rows:
            if java_equals(row.category, category):
                count = count + 1 if count != 2147483647 else -2147483648
        return count
    

    def row(self, index: int) -> Row:
        category: str = self.categories.get(self.page_field)
        current: int = 0
        for row in self.rows:
            if java_equals(row.category, category) and ((current := current + 1) - 1 if current < 1073741823 else ((current := current + 1) - 1 if current != 2147483647 else (current := -2147483648) + 4294967295)) == index:
                return row
        raise IndexError("Settings row " + str(index))
    

    def capacity(self) -> int:
        if self.pause:
            return len(self.buttons)
        return max(1, java_idiv(((_jw if (_jw := self.bounds[22] + self.bounds[2]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), ((_jw if (_jw := self.bounds[6] + self.bounds[2]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
    

    def top(self, index: int) -> int:
        return (_jw if (_jw := self.bounds[4] + (index - self.first) * (self.bounds[6] + self.bounds[2])) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    @staticmethod
    def contains(bounds: list[int], offset: int, x: int, y: int) -> bool:
        return x >= bounds[offset] and y >= bounds[offset + 1] and x < (_jw if (_jw := bounds[offset] + bounds[offset + 2]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) and y < (_jw if (_jw := bounds[offset + 1] + bounds[offset + 3]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    # throws Exception
    def adjust(self, state: GDInstructionState, item: Item, desired: float) -> None:
        previous: float = item.value
        item.assign(desired)
        if previous != item.value:
            self.changed_field = state.frameIndex()
            state.dialogs.write(state, self, item)
    

    def select(self, state: GDInstructionState, index: int) -> None:
        if self.selection != index:
            self.moved_field = state.frameIndex()
        self.selection = index
        self.first = max(0, min(self.first, index))
        if index >= (_jw if (_jw := self.first + self.capacity()) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
            self.first = (_jw if (_jw := index - self.capacity() + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    # throws Exception
    def input(self, state: GDInstructionState, layer: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        frame: int = state.frameIndex()
        if self.lastInput == frame:
            return
        self.lastInput = frame
        self.clicked_field = ""
        if not (java_predicate(layer, "isVisible")):
            return
        px: int = state.dialogCoordinate(layer, True)
        py: int = state.dialogCoordinate(layer, False)
        if (self.closeOnEscape and state.justPressed("Escape")) or (not (self.pause) and GDSettingsDialog.contains(self.bounds, 11, px, py)):
            self.close(state, layer)
            return
        if not (self.pause):
            if GDSettingsDialog.contains(self.bounds, 15, px, py):
                for row in self.rows:
                    self.adjust(state, row.item, row.item.initial)
                return
            if self.categories.size() > 1 and py >= self.bounds[8] and py < (_jw if (_jw := self.bounds[8] + self.bounds[10]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) and px >= self.bounds[7]:
                requested: int = java_idiv(((_jw if (_jw := px - self.bounds[7]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), ((_jw if (_jw := self.bounds[9] + self.bounds[2]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                if requested < self.categories.size() and requested != self.page_field:
                    self.page_field = requested
                    self.first = 0
                    self.selection = 0
                    self.moved_field = frame
                return
        count: int = self.count()
        if count == 0:
            return
        if state.justPressed("Up") or state.justPressed("w"):
            self.select(state, java_irem(((_jw if (_jw := self.selection + count - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), count))
        if state.justPressed("Down") or state.justPressed("s"):
            self.select(state, java_irem(((_jw if (_jw := self.selection + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), count))
        left: int = self.bounds[3]
        width: int = self.bounds[5]
        hit: bool = False
        if px >= left and px < (_jw if (_jw := left + width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
            for i in range(self.first, min(count, (_jw if (_jw := self.first + self.capacity()) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
                if py >= self.top(i) and py < (_jw if (_jw := self.top(i) + self.bounds[6]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
                    self.select(state, i)
                    hit = True
                    break
        confirm: bool = state.justPressed("Return") or state.justPressed("Space")
        if self.pause:
            if hit or confirm:
                self.clicked_field = self.buttons[self.selection]
                self.close(state, layer)
            return
        previous: bool = state.justPressed("Left") or state.justPressed("a")
        next: bool = state.justPressed("Right") or state.justPressed("d")
        if not (hit) and not (previous) and not (next) and not (confirm):
            return
        item: Item = self.row(self.selection).item
        if item.kind == GDSettingsDialog.TOGGLE:
            self.adjust(state, item, float((0 if item.value >= 0.5 else 1)))
        elif item.kind == GDSettingsDialog.CHOICE:
            step: int = (-1 if previous or hit and px < (_jw if (_jw := left + java_idiv((_jw if (_jw := width * 3) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 5)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) else 1)
            size: int = len(item.choices)
            if size > 0:
                self.adjust(state, item, float(java_irem(((_jw if (_jw := java_d2i(item.value) + size + step) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), size)))
        elif hit:
            sliderLeft: int = (_jw if (_jw := left + java_idiv(width, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            fraction: float = java_fdiv(float(((_jw if (_jw := px - sliderLeft) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))), float(max(1, (_jw if (_jw := java_idiv(width, 2) - 100) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
            self.adjust(state, item, item.low + (item.high - item.low) * java_fmax(0, java_fmin(1, fraction)))
        elif not (confirm):
            self.adjust(state, item, item.value + ((-item.step if previous else item.step)))
    

    @staticmethod
    def box(g: Graphics, left: int, top: int, w: int, h: int, color: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        if w <= 0 or h <= 0:
            return
        g.setColor((0xff000000 - 0x100000000) | color)
        if w < 12 or h < 12:
            g.fillRect(left, top, w, h)
            return
        g.fillRect(left, (_jw if (_jw := top + 4) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), w, (_jw if (_jw := h - 8) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        g.fillRect((_jw if (_jw := left + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := w - 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 2)
        g.fillRect((_jw if (_jw := left + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + h - 4) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := w - 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 2)
        g.fillRect((_jw if (_jw := left + 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := w - 4) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 1)
        g.fillRect((_jw if (_jw := left + 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + h - 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := w - 4) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 1)
        g.fillRect((_jw if (_jw := left + 4) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), top, (_jw if (_jw := w - 8) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 1)
        g.fillRect((_jw if (_jw := left + 4) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + h - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := w - 8) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 1)
    

    @staticmethod
    def text(g: Graphics, label: str, left: int, middle: int, color: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        g.setColor((0xff000000 - 0x100000000) | color)
        g.drawString(label, left, middle - java_divide(g.getFont().getHeight(), 2), Graphics.TOP | Graphics.LEFT)
    

    @staticmethod
    def center(g: Graphics, label: str, x: int, middle: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        GDSettingsDialog.text(g, label, x - java_divide(g.getFont().stringWidth(label), 2), middle, 0xffffff)
    

    def paint(self, graphics: Graphics, x: int, y: int) -> None:
        from javax.microedition.lcdui.Font import Font
        from javax.microedition.lcdui.Graphics import Graphics
        original: Font = graphics.getFont()
        color: int = graphics.getColor()
        width: int = self.bounds[0]
        height: int = self.bounds[1]
        accent: int = (0x9959ba if self.pause else 0x316eaf)
        try:
            GDSettingsDialog.box(graphics, (_jw if (_jw := x + 16) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + 16) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := width - 32) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := height - 32) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0x172640)
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 30))
            GDSettingsDialog.center(graphics, self.title, (_jw if (_jw := x + java_idiv(width, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + 58) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22))
            if not (self.pause):
                GDSettingsDialog.box(graphics, (_jw if (_jw := x + self.bounds[11]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + self.bounds[12]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.bounds[13], self.bounds[14], 0x953a64)
                GDSettingsDialog.center(graphics, "X", (_jw if (_jw := x + self.bounds[11] + java_idiv(self.bounds[13], 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + self.bounds[12] + java_idiv(self.bounds[14], 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if self.categories.size() > 1:
                    for i in range(0, self.categories.size()):
                        left: int = (_jw if (_jw := x + self.bounds[7] + i * (self.bounds[9] + self.bounds[2])) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        GDSettingsDialog.box(graphics, left, (_jw if (_jw := y + self.bounds[8]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.bounds[9], self.bounds[10], (accent if i == self.page_field else 0x324763))
                        GDSettingsDialog.center(graphics, self.categories.get(i), (_jw if (_jw := left + java_idiv(self.bounds[9], 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + self.bounds[8] + java_idiv(self.bounds[10], 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                GDSettingsDialog.box(graphics, (_jw if (_jw := x + self.bounds[15]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + self.bounds[16]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.bounds[17], self.bounds[18], 0x804666)
                GDSettingsDialog.center(graphics, self.resetLabel, (_jw if (_jw := x + self.bounds[15] + java_idiv(self.bounds[17], 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + self.bounds[16] + java_idiv(self.bounds[18], 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if self.count() > 0 and not (java_predicate(self.row(self.selection).description, "isEmpty")) and width > 700:
                    graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 18))
                    GDSettingsDialog.text(graphics, self.row(self.selection).description, (_jw if (_jw := x + self.bounds[15] + self.bounds[17] + 14) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + self.bounds[16] + java_idiv(self.bounds[18], 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0xbbcde4)
                    graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22))
            left: int = (_jw if (_jw := x + self.bounds[3]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            w: int = self.bounds[5]
            h: int = self.bounds[6]
            for i in range(self.first, min(self.count(), (_jw if (_jw := self.first + self.capacity()) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
                top: int = (_jw if (_jw := y + self.top(i)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                middle: int = (_jw if (_jw := top + java_idiv(h, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                GDSettingsDialog.box(graphics, left, top, w, h, (accent if i == self.selection else 0x2a415e))
                if self.pause:
                    GDSettingsDialog.center(graphics, self.buttons[i], (_jw if (_jw := left + java_idiv(w, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), middle)
                else:
                    row: Row = self.row(i)
                    item: Item = row.item
                    GDSettingsDialog.text(graphics, row.caption, (_jw if (_jw := left + 16) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), middle, 0xffffff)
                    if item.kind == GDSettingsDialog.SLIDER:
                        track: int = (_jw if (_jw := left + java_idiv(w, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        range: int = (_jw if (_jw := java_idiv(w, 2) - 100) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        fill: int = (_jw if (_jw := java_round(java_fdiv(float(range) * (item.value - item.low), java_fmax(0.000001, item.high - item.low)))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        GDSettingsDialog.box(graphics, track, (_jw if (_jw := middle - 4) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), range, 8, 0x101c2b)
                        if fill > 0:
                            GDSettingsDialog.box(graphics, track, (_jw if (_jw := middle - 4) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), fill, 8, 0x88d9ed)
                        graphics.setColor((0xffffffff - 0x100000000))
                        graphics.fillArc((_jw if (_jw := track + fill - 8) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := middle - 8) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 16, 16, 0, 360)
                        GDSettingsDialog.center(graphics, item.label(), (_jw if (_jw := left + w - 51) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), middle)
                    elif item.kind == GDSettingsDialog.TOGGLE:
                        GDSettingsDialog.box(graphics, (_jw if (_jw := left + w - 108) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + 14) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 90, (_jw if (_jw := h - 28) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (0x267958 if item.value >= 0.5 else 0x536079))
                        GDSettingsDialog.center(graphics, item.label(), (_jw if (_jw := left + w - 63) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), middle)
                    else:
                        GDSettingsDialog.center(graphics, "<  " + (_js if (_js := item.label()) is not None else "null") + "  >", (_jw if (_jw := left + java_idiv((_jw if (_jw := 3 * w) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 4)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), middle)
        finally:
            graphics.setFont(original)
            graphics.setColor(color)
# from java.util.ArrayList import ArrayList
# from java.util.HashMap import HashMap
# from javax.microedition.lcdui.Font import Font
# from javax.microedition.lcdui.Graphics import Graphics
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
# from org.json.me.JSONObject import JSONObject


def _GDSettingsDialog_EMPTY() -> object:
    return GDSettingsDialog(False, False, False, False, "", "", "", [0] * (0), [None] * (0))

lazy_static(GDSettingsDialog, "EMPTY", _GDSettingsDialog_EMPTY)

