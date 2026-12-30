# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


# Native periodic ObjectSpawner behavior. Capacity is lifetime remaining, maximum is concurrently alive. 
class GDObjectSpawner:

    def _init_fields(self) -> None:
        from java.util.ArrayList import ArrayList
        self.children: ArrayList[GDGameLayer] = ArrayList()
        if "maximum" not in vars(self): self.maximum: int = 0
        if "offsetX" not in vars(self): self.offsetX: int = 0
        if "offsetY" not in vars(self): self.offsetY: int = 0
        if "last" not in vars(self): self.last: int = 0
        if "full" not in vars(self): self.full: bool = False
        if "unlimited" not in vars(self): self.unlimited: bool = False
        if "capacity_field" not in vars(self): self.capacity_field: int = 0
        if "period_field" not in vars(self): self.period_field: float = 0.0
        if "spawned" not in vars(self): self.spawned: bool = False

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    def configure(self, period: float, capacity: int, maximum: int, offsetX: int, offsetY: int, unlimited: bool) -> None:
        self.period_field = period
        self.capacity_field = capacity
        self.maximum = maximum
        self.offsetX = offsetX
        self.offsetY = offsetY
        self.unlimited = unlimited
    

    def capacity(self) -> int:
        return self.capacity_field
    

    def period(self) -> float:
        return self.period_field
    

    def active(self) -> int:
        return self.children.size()
    

    # throws Exception
    def spawn(self, state: GDInstructionState, owner: GDGameLayer, target: GDExtensionObjectList) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.spawned = False
        now: int = state.sceneTime()
        for i in range((_jw if (_jw := self.children.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0 - 1, -1):
            child: GDGameLayer = self.children.get(i)
            if java_predicate(child, "isDestroyed") or not (target.instances.contains(child)):
                self.children.remove(i)
        if self.maximum > 0 and self.children.size() >= self.maximum:
            self.full = True
            return
        if self.full or now < self.last:
            self.last = now
            self.full = False
        if (not (self.unlimited) and self.capacity_field <= 0) or float((_jw if (_jw := now - self.last) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000)) <= 1000.0 * self.period_field:
            return
        child: GDGameLayer = target.create(state, owner.gdObject.BoundingBoxCenterX() + self.offsetX, owner.gdObject.BoundingBoxCenterY() + self.offsetY, owner.gdObject.gdLayerName)
        child.linkedGDGameLayerList.add(owner)
        owner.linkedGDGameLayerList.add(child)
        self.children.add(child)
        if not (self.unlimited):
            self.capacity_field = self.capacity_field - 1 if self.capacity_field != -2147483648 else 2147483647
        self.last = now
        self.spawned = True
# from java.util.ArrayList import ArrayList
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer


