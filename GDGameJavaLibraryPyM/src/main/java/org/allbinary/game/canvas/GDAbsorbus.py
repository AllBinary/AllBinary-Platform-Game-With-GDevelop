# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin


# Native implementation of the supplied Absorbus event functions. 
class GDAbsorbus:
    REFERENCE_DIAMETER: float = 124.0
    

    def __init__(self) -> None:
        pass
    

    @staticmethod
    def selected(candidates: ArrayList[GDGameLayer], picked: list[GDGameLayer], slot: int, newest: bool) -> GDGameLayer:
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if slot >= 0 and slot < len(picked) and candidates.contains(picked[slot]):
            return picked[slot]
        for candidate in picked:
            if candidate is not None and candidates.contains(candidate):
                return candidate
        return candidates.get(((_jw if (_jw := candidates.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if newest else 0))
    

    # throws Exception
    @staticmethod
    def execute(data: GDInstruction, action: str, picked: list[GDGameLayer], sourceSlot: int, targetSlot: int) -> bool:
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        place: bool = java_equals(action, "Absorbus::PlaceImage")
        remove: bool = java_equals(action, "Absorbus::RemoveWithImage")
        sources: ArrayList[GDGameLayer] = ArrayList()
        targets: ArrayList[GDGameLayer] = ArrayList()
        data.collect(data.p(1), sources)
        data.collect(data.p((2 if place or remove else 3)), targets)
        if java_predicate(sources, "isEmpty") or java_predicate(targets, "isEmpty"):
            return False
        first: GDGameLayer = GDAbsorbus.selected(sources, picked, sourceSlot, place)
        if java_predicate(first, "isDestroyed"):
            return False
        if remove:
            attached: bool = False
            for image in targets:
                if not (java_predicate(image, "isDestroyed")) and data.state.attached(image, first):
                    image.setDestroyed(True)
                    attached = True
            if attached:
                first.setDestroyed(True)
            return attached
        second: GDGameLayer = GDAbsorbus.selected(targets, picked, targetSlot, place)
        if second is first or java_predicate(second, "isDestroyed"):
            return False
        if place:
            scale: float = java_fdiv(float(first.gdObject.width), GDAbsorbus.REFERENCE_DIAMETER)
            second.gdObject.scaleX = scale
            second.gdObject.scaleY = scale
            second.setScalable()
            GDAbsorbus.center(second, first.gdObject.CenterX(), first.gdObject.CenterY())
            return True
        physics: GDPhysicsWorld = data.state.physics()
        if not (physics.ready()):
            return False
        dx: float = second.gdObject.CenterX() - first.gdObject.CenterX()
        dy: float = second.gdObject.CenterY() - first.gdObject.CenterY()
        vx: float = physics.velocity(first, True)
        vy: float = physics.velocity(first, False)
        otherX: float = physics.velocity(second, True)
        otherY: float = physics.velocity(second, False)
        if java_equals(action, "Absorbus::AreGoingNearer"):
            return dx * (vx - otherX) + dy * (vy - otherY) > 0.0
        diameter: float = float(first.gdObject.width)
        other: float = float(second.gdObject.width)
        reduced: float = max(0, 2 * math.hypot(dx, dy) - diameter)
        if reduced >= other or diameter <= 0.0:
            return False
        original: float = diameter * diameter
        transferred: float = other * other - reduced * reduced
        total: float = original + transferred
        GDAbsorbus.resize(physics, first, (_jw if (_jw := java_round(math.sqrt(total))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        GDAbsorbus.resize(physics, second, (_jw if (_jw := java_round(reduced)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        physics.velocity(first, ((vx * original + otherX * transferred) / total if total else java_fdiv((vx * original + otherX * transferred), total)), ((vy * original + otherY * transferred) / total if total else java_fdiv((vy * original + otherY * transferred), total)))
        return True
    

    # throws Exception
    @staticmethod
    def center(layer: GDGameLayer, x: int, y: int) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        layer.setPosition(layer.getXP() + x - layer.gdObject.CenterX(), layer.getYP() + y - layer.gdObject.CenterY(), layer.getZP())
        layer.updateGDObject(0)
    

    # throws Exception
    @staticmethod
    def resize(physics: GDPhysicsWorld, layer: GDGameLayer, size: int) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layout.GDObject import GDObject
        anyType: GDObject = layer.gdObject
        x: int = anyType.CenterX()
        y: int = anyType.CenterY()
        anyType.scaleX *= java_fdiv(float(size), float(max(1, anyType.width)))
        anyType.scaleY *= java_fdiv(float(size), float(max(1, anyType.height)))
        anyType.updateSize(size, size)
        layer.updateSize()
        layer.setScalable()
        GDAbsorbus.center(layer, x, y)
        physics.resizeCircle(layer, size)
# from java.util.ArrayList import ArrayList
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.GDObject import GDObject


