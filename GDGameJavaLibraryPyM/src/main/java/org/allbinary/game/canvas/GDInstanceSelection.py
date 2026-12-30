# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
import random
from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


# Picks are scoped by the generated condition/action IDs, including parent event picks. 
class GDInstanceSelection:

    def _init_fields(self) -> None:
        from java.util.IdentityHashMap import IdentityHashMap
        self.members: IdentityHashMap[GDGameLayer, bool] = IdentityHashMap()

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    def reset(self) -> None:
        self.members.clear()
    

    def include(self, layer: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.members.put(layer, True)
    

    def includes(self, layer: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return java_equals(True, self.members.get(layer))
    

    def consider(self, layer: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.members.containsKey(layer)):
            self.members.put(layer, False)
    

    def restrict(self, layers: ArrayList[GDGameLayer]) -> None:
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        for i in range((_jw if (_jw := layers.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0 - 1, -1):
            layer: GDGameLayer = layers.get(i)
            if java_equals(False, self.members.get(layer)):
                layers.remove(i)
    

    # throws Exception
    def choose(self, layers: ArrayList[GDGameLayer], random: random.Random) -> bool:
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        live: int = 0
        for layer in layers:
            self.consider(layer)
            if not (java_predicate(layer, "isDestroyed")):
                live = live + 1 if live != 2147483647 else -2147483648
        if live == 0:
            return False
        index: int = random.randrange(live)
        for layer in layers:
            if not (java_predicate(layer, "isDestroyed")) and ((index := index - 1) + 1 if index > -1073741823 else ((index := index - 1) + 1 if index != -2147483648 else (index := 2147483647) - 4294967295)) == 0:
                self.include(layer)
                return True
        return False
    

    # throws Exception
    def facing(self, subjects: ArrayList[GDGameLayer], targets: ArrayList[GDGameLayer], tolerance: float, inverted: bool) -> bool:
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layout.GDObject import GDObject
        matched: bool = False
        if not (inverted):
            for layer in targets:
                self.consider(layer)
        for first in subjects:
            self.consider(first)
            if java_predicate(first, "isDestroyed"):
                continue
            subject: GDObject = first.gdObject
            x: float = subject.X() + float(subject.width) * 0.5
            y: float = subject.Y() + float(subject.height) * 0.5
            any: bool = False
            for second in targets:
                if first is second or java_predicate(second, "isDestroyed"):
                    continue
                target: GDObject = second.gdObject
                dx: float = target.X() + float(target.width) * 0.5 - x
                dy: float = target.Y() + float(target.height) * 0.5 - y
                angle: float = math.degrees(math.atan2(dy, dx))
                delta: float = math.IEEEremainder(subject.Angle() - angle, 360.0)
                if abs(delta) <= tolerance * 0.5:
                    any = True
                    if not (inverted):
                        self.include(second)
            if any != inverted:
                self.include(first)
                matched = True
        return matched
# from java.util.ArrayList import ArrayList
# from java.util.IdentityHashMap import IdentityHashMap
# from java.util.Random import Random
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.GDObject import GDObject


