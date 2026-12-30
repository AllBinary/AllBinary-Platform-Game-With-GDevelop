# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from java.lang.JavaRuntimeStatic import lazy_static


# An in-memory inventory and dialog for game tokens, with no payment or network API. 
class GDShopDialog:
    EMPTY: GDShopDialog = None
    class Item:

        def _init_fields(self) -> None:
            if "id" not in vars(self): self.id: str = None
            if "title" not in vars(self): self.title: str = None
            if "description" not in vars(self): self.description: str = None
            if "icon" not in vars(self): self.icon: str = None
            if "category" not in vars(self): self.category: str = None
            if "base" not in vars(self): self.base: int = 0
            self.currency: str = "Coins"
            self.lockReason: str = ""
            self.multiplier: float = 1.0
            if "level" not in vars(self): self.level: int = 0
            self.max: int = 1
            if "equip" not in vars(self): self.equip: bool = False
            if "locked" not in vars(self): self.locked: bool = False
        

        def __init__(self, id: str, title: str, description: str, price: int, icon: str, category: str) -> None:
            __class__._init_fields(self)
            self.id = id
            self.title = title
            self.description = description
            self.base = __import__("builtins").max(0, price)
            self.icon = icon
            self.category = category
        

        def price(self) -> int:
            return (_jw if (_jw := min(2147483647, java_round(float(self.base) * math.pow(self.multiplier, self.level)))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        

        def maxed(self) -> bool:
            return self.max > 0 and self.level >= self.max

    def _init_fields(self) -> None:
        from java.util.ArrayList import ArrayList
        from java.util.HashMap import HashMap
        self.items: ArrayList[Item] = ArrayList()
        self.groups: ArrayList[str] = ArrayList()
        self.byId: HashMap[str, Item] = HashMap()
        self.equipped_field: HashMap[str, str] = HashMap()
        self.balances: HashMap[str, int] = HashMap()
        self.icons: HashMap[str, list[GDWorldImage]] = HashMap()
        if "bounds" not in vars(self): self.bounds: list[int] = None
        if "title" not in vars(self): self.title: str = None
        if "counter" not in vars(self): self.counter: bool = False
        if "autoEquip" not in vars(self): self.autoEquip: bool = False
        if "page" not in vars(self): self.page: int = 0
        if "offset" not in vars(self): self.offset: int = 0
        if "amount_field" not in vars(self): self.amount_field: int = 0
        self.last: int = -1
        self.closed_field: int = -1
        self.bought_field: str = ""
        self.failure_field: str = ""
    

    def __init__(self, title: str, counter: bool, autoEquip: bool, bounds: list[int]) -> None:
        __class__._init_fields(self)
        self.title = title
        self.counter = counter
        self.autoEquip = autoEquip
        self.bounds = bounds
    

    def icon(self, key: str, texture: list[GDWorldImage]) -> None:
        from org.allbinary.game.layer.GDWorldImage import GDWorldImage
        self.icons.put(key, texture)
    

    def money_j1(self, currency: str) -> int:
        return self.balances.getOrDefault(currency, 0)
    

    def amount_j0(self) -> int:
        return self.amount_field
    

    def count(self) -> int:
        return self.items.size()
    

    def level(self, id: str) -> int:
        return (self.byId.get(id).level if self.byId.containsKey(id) else 0)
    

    def image(self, id: str) -> str:
        return (self.byId.get(id).icon if self.byId.containsKey(id) else "")
    

    def equipped(self, group: str) -> str:
        return self.equipped_field.getOrDefault(group, "")
    

    def failure(self) -> str:
        return self.failure_field
    

    def bought(self) -> str:
        return self.bought_field
    

    def closed(self, frame: long) -> bool:
        return self.closed_field == frame
    

    def known(self, id: str) -> bool:
        return self.byId.containsKey(id)
    

    def item(self, id: str) -> Item:
        return self.byId.get(id)
    

    def money_j2(self, currency: str, total: int) -> None:
        self.balances.put(currency, max(0, total))

    def money(self, *args):
        implementation = __class__.__dict__.get("money_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().money(*args)
    

    def amount_j1(self, total: int) -> None:
        self.amount_field = max(0, total)

    def amount(self, *args):
        implementation = __class__.__dict__.get("amount_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().amount(*args)
    

    def reset(self, layer: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.items.clear()
        self.groups.clear()
        self.byId.clear()
        self.equipped_field.clear()
        self.balances.clear()
        self.amount_field = 0
        self.closed_field = -1
        self.last = -1
        self.bought_field = ""
        self.failure_field = ""
        layer.setVisible(self.counter)
    

    def add(self, id: str, title: str, description: str, price: int, icon: str, category: str) -> None:
        if java_predicate(id, "isEmpty") or self.byId.containsKey(id):
            return
        item: Item = GDShopDialog.Item(id, title, description, price, icon, category)
        self.items.add(item)
        self.byId.put(id, item)
        if not (self.groups.contains(category)):
            self.groups.add(category)
    

    def equip(self, item: Item) -> None:
        if item.equip and item.level > 0:
            self.equipped_field.put(item.category, item.id)
    

    # throws Exception
    def save(self) -> str:
        from org.json.me.JSONObject import JSONObject
        data: JSONObject = JSONObject()
        for item in self.items:
            if item.level <= 0:
                continue
            state: JSONObject = JSONObject()
            (getattr(state, "put_j2_4", state.put) if type(state).__name__ == "JSONObject" else state.put)("level", item.level)
            state.put("equipped", java_equals(item.id, self.equipped(item.category)))
            (getattr(data, "put_j2_7", data.put) if type(data).__name__ == "JSONObject" else data.put)(item.id, state)
        return str(data)
    

    # throws Exception
    def load(self, saved: str) -> None:
        from org.json.me.JSONObject import JSONObject
        if java_predicate(saved, "isEmpty"):
            return
        data: JSONObject = JSONObject(saved)
        for item in self.items:
            if not (data.has(item.id)):
                continue
            fields: JSONObject = data.getJSONObject(item.id)
            item.level = max(0, fields.getInt("level"))
            if fields.getBoolean("equipped"):
                self.equip(item)
    

    def open(self, layer: GDGameLayer, frame: long) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.page = 0
        self.offset = 0
        self.bought_field = ""
        self.failure_field = ""
        self.last = frame
        self.closed_field = -1
        layer.setVisible(True)
    

    def spendTokens(self, item: Item) -> None:
        if item.locked:
            self.failure_field = "Locked"
            return
        if item.maxed():
            if item.equip:
                self.equip(item)
            else:
                self.failure_field = "MaxLevel"
            return
        funds: int = self.money(item.currency)
        price: int = item.price()
        if funds < price:
            self.failure_field = "NotEnoughMoney"
            return
        self.money(item.currency, (_jw if (_jw := funds - price) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        item.level = item.level + 1 if item.level != 2147483647 else -2147483648
        if self.autoEquip:
            self.equip(item)
        self.bought_field = item.id
    

    def current(self, item: Item) -> bool:
        return java_predicate(self.groups, "isEmpty") or java_equals(self.groups.get(self.page), item.category)
    

    def columns(self) -> int:
        return max(1, self.bounds[2])
    

    def rowHeight(self) -> int:
        return (min(self.bounds[8], java_idiv(((_jw if (_jw := self.bounds[20] - self.bounds[3]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)) if self.columns() > 1 else self.bounds[8])
    

    def capacity(self) -> int:
        return (_jw if (_jw := self.columns() * max(1, java_idiv(((_jw if (_jw := self.bounds[20] + self.bounds[3]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), ((_jw if (_jw := self.rowHeight() + self.bounds[3]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    def left(self, index: int) -> int:
        return (_jw if (_jw := self.bounds[5] + java_irem(index, self.columns()) * (self.bounds[7] + self.bounds[4])) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    def top(self, index: int) -> int:
        return (_jw if (_jw := self.bounds[6] + java_idiv(index, self.columns()) * (self.rowHeight() + self.bounds[3])) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    def visibleCount(self) -> int:
        size: int = 0
        for item in self.items:
            if self.current(item):
                size = size + 1 if size != 2147483647 else -2147483648
        return size
    

    def input(self, state: GDInstructionState, layer: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if self.counter or self.last == state.frameIndex():
            return
        self.last = state.frameIndex()
        self.bought_field = ""
        self.failure_field = ""
        if not (java_predicate(layer, "isVisible")):
            return
        x: int = state.dialogCoordinate(layer, True)
        y: int = state.dialogCoordinate(layer, False)
        if state.justPressed("Escape") or (x >= self.bounds[13] and x < (_jw if (_jw := self.bounds[13] + self.bounds[15]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) and y >= self.bounds[14] and y < (_jw if (_jw := self.bounds[14] + self.bounds[16]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
            self.closed_field = self.last
            layer.setVisible(False)
            return
        if self.groups.size() > 1 and x >= self.bounds[9] and y >= self.bounds[10] and y < (_jw if (_jw := self.bounds[10] + self.bounds[12]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
            tab: int = java_idiv(((_jw if (_jw := x - self.bounds[9]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), ((_jw if (_jw := self.bounds[11] + self.bounds[4]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
            if tab < self.groups.size():
                self.page = tab
                self.offset = 0
            return
        size: int = self.visibleCount()
        if size > self.capacity():
            edge: bool = x >= (_jw if (_jw := self.bounds[0] - 66) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) and x < self.bounds[0] and y >= self.bounds[6]
            if state.justPressed("Up") or (edge and y < java_idiv(self.bounds[1], 2)):
                self.offset = max(0, (_jw if (_jw := self.offset - self.columns()) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                return
            if state.justPressed("Down") or edge:
                if (_jw if (_jw := self.offset + self.capacity()) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < size:
                    self.offset = (_jw if (_jw := self.offset + self.columns()) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                return
        if x < 0 or y < 0:
            return
        available: int = 0
        for item in self.items:
            if not (self.current(item)):
                continue
            index: int = (_jw if (_jw := ((available := available + 1) - 1 if available < 1073741823 else ((available := available + 1) - 1 if available != 2147483647 else (available := -2147483648) + 4294967295)) - self.offset) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if index < 0:
                continue
            if index >= self.capacity():
                break
            left: int = self.left(index)
            top: int = self.top(index)
            if x >= left and x < (_jw if (_jw := left + self.bounds[7]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) and y >= top and y < (_jw if (_jw := top + self.rowHeight()) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
                self.spendTokens(item)
                return
    

    def glyph(self, g: Graphics, key: str, x: int, y: int, size: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        if self.icons.containsKey(key):
            self.icons.get(key)[0].draw(g, x, y, 0, size, size)
    

    def paintRow(self, g: Graphics, item: Item, left: int, top: int) -> None:
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from javax.microedition.lcdui.Graphics import Graphics
        w: int = self.bounds[7]
        h: int = self.rowHeight()
        GDSettingsDialog.box(g, left, top, w, h, (0x503b54 if item.locked else 0x283f5e))
        state: str = (item.lockReason if item.locked else ((("Equipped" if java_equals(item.id, self.equipped(item.category)) else ("Equip" if item.equip else "Owned"))) if item.maxed() else str(item.price()) + " " + (item.currency if item.currency is not None else "null")))
        if self.columns() == 1:
            self.glyph(g, item.icon, (_jw if (_jw := left + 14) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + java_idiv(((_jw if (_jw := h - 54) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 54)
            GDSettingsDialog.text(g, (item.title if item.title is not None else "null") + java_str((("   " + str(item.level) + "/" + str(item.max) if item.max > 1 else ""))), (_jw if (_jw := left + 86) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + java_idiv(h, 3)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0xffffff)
            GDSettingsDialog.text(g, item.description, (_jw if (_jw := left + 86) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + java_idiv((_jw if (_jw := 2 * h) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 3)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0x99c4ef)
            GDSettingsDialog.box(g, (_jw if (_jw := left + w - 177) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + 16) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 158, (_jw if (_jw := h - 32) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (0x7e4863 if item.locked else 0x1b7260))
            GDSettingsDialog.center(g, state, (_jw if (_jw := left + w - 98) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + java_idiv(h, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        else:
            center: int = (_jw if (_jw := left + java_idiv(w, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            self.glyph(g, item.icon, (_jw if (_jw := center - 40) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + 22) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 80)
            GDSettingsDialog.center(g, item.title, center, (_jw if (_jw := top + 122) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            GDSettingsDialog.box(g, (_jw if (_jw := left + 8) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + h - 63) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := w - 16) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 50, 0x1b7260)
            GDSettingsDialog.center(g, state, center, (_jw if (_jw := top + h - 38) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    

    @staticmethod
    def paintNotice(g: Graphics, x: int, y: int, message: str) -> None:
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from javax.microedition.lcdui.Font import Font
        from javax.microedition.lcdui.Graphics import Graphics
        font: Font = g.getFont()
        color: int = g.getColor()
        try:
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 26))
            w: int = g.getFont().stringWidth(message) + 22
            GDSettingsDialog.box(g, (_jw if (_jw := x - java_idiv(w, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y - 20) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), w, 40, 0x18354e)
            GDSettingsDialog.center(g, message, x, y)
        finally:
            g.setFont(font)
            g.setColor(color)
    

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
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from javax.microedition.lcdui.Font import Font
        from javax.microedition.lcdui.Graphics import Graphics
        original: Font = g.getFont()
        color: int = g.getColor()
        width: int = self.bounds[0]
        height: int = self.bounds[1]
        try:
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22))
            if self.counter:
                GDSettingsDialog.box(g, (_jw if (_jw := x + 5) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + 5) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := width - 10) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := height - 10) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0x162944)
                self.glyph(g, self.title, (_jw if (_jw := x + 13) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + 7) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 32)
                GDSettingsDialog.text(g, java_str(self.amount_field), (_jw if (_jw := x + 51) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + java_idiv(height, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0xffffff)
                return
            GDSettingsDialog.box(g, (_jw if (_jw := x + 15) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + 15) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := width - 30) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := height - 30) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0x18263a)
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 30))
            GDSettingsDialog.text(g, self.title, (_jw if (_jw := x + self.bounds[5]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + 64) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0xffffff)
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22))
            GDSettingsDialog.text(g, "Coins " + java_str(self.money("Coins")) + "     Gems " + java_str(self.money("Gems")), (_jw if (_jw := x + java_idiv(width, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + 64) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0xfadb77)
            GDSettingsDialog.box(g, (_jw if (_jw := x + self.bounds[13]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + self.bounds[14]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.bounds[15], self.bounds[16], 0x9b4564)
            GDSettingsDialog.center(g, "X", (_jw if (_jw := x + self.bounds[13] + java_idiv(self.bounds[15], 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + self.bounds[14] + java_idiv(self.bounds[16], 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if self.groups.size() > 1:
                for i in range(0, self.groups.size()):
                    tab: int = (_jw if (_jw := x + self.bounds[9] + i * (self.bounds[11] + self.bounds[4])) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    GDSettingsDialog.box(g, tab, (_jw if (_jw := y + self.bounds[10]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.bounds[11], self.bounds[12], (0x3574aa if self.page == i else 0x324763))
                    GDSettingsDialog.center(g, self.groups.get(i), (_jw if (_jw := tab + java_idiv(self.bounds[11], 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + self.bounds[10] + java_idiv(self.bounds[12], 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            available: int = 0
            for item in self.items:
                if not (self.current(item)):
                    continue
                index: int = (_jw if (_jw := ((available := available + 1) - 1 if available < 1073741823 else ((available := available + 1) - 1 if available != 2147483647 else (available := -2147483648) + 4294967295)) - self.offset) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if index < 0:
                    continue
                if index >= self.capacity():
                    break
                self.paintRow(g, item, (_jw if (_jw := x + self.left(index)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + self.top(index)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            count: int = self.visibleCount()
            if count > self.capacity():
                edge: int = (_jw if (_jw := x + width - 61) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                GDSettingsDialog.box(g, edge, (_jw if (_jw := y + self.bounds[6]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 39, 50, 0x316eaf)
                GDSettingsDialog.center(g, "^", (_jw if (_jw := edge + 20) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + self.bounds[6] + 25) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                GDSettingsDialog.box(g, edge, (_jw if (_jw := y + height - 89) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 39, 50, 0x316eaf)
                GDSettingsDialog.center(g, "v", (_jw if (_jw := edge + 20) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + height - 64) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                GDSettingsDialog.text(g, str(((_jw if (_jw := self.offset + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + " - " + str(min(count, (_jw if (_jw := self.offset + self.capacity()) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + " / " + str(count), (_jw if (_jw := x + self.bounds[5]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + 139) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0xb5deff)
        finally:
            g.setFont(original)
            g.setColor(color)
# from java.util.ArrayList import ArrayList
# from java.util.HashMap import HashMap
# from javax.microedition.lcdui.Font import Font
# from javax.microedition.lcdui.Graphics import Graphics
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layer.GDWorldImage import GDWorldImage
# from org.json.me.JSONObject import JSONObject


def _GDShopDialog_EMPTY() -> object:
    return GDShopDialog("", False, False, [0] * (0))

lazy_static(GDShopDialog, "EMPTY", _GDShopDialog_EMPTY)

