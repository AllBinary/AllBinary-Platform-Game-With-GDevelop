# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


# Permanent polar forces applied from event-defined projectile behaviors, in scene pixels/second. 
class GDEventForces:
    class Motion:

        def _init_fields(self) -> None:
            if "vx" not in vars(self): self.vx: float = 0.0
            if "vy" not in vars(self): self.vy: float = 0.0
            if "xFraction" not in vars(self): self.xFraction: float = 0.0
            if "yFraction" not in vars(self): self.yFraction: float = 0.0
            if "angleFraction" not in vars(self): self.angleFraction: float = 0.0
            self.impulseFrame: int = -1
            if "frameX" not in vars(self): self.frameX: float = 0.0
            if "frameY" not in vars(self): self.frameY: float = 0.0

        def __init__(self) -> None:
            __class__._init_fields(self)

    def _init_fields(self) -> None:
        from java.util.WeakHashMap import WeakHashMap
        self.motions: WeakHashMap[GDObject, Motion] = WeakHashMap()

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    def setVelocity(self, layer: GDGameLayer, x: float, y: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        motion: Motion = GDEventForces.Motion()
        motion.vx = x
        motion.vy = y
        self.motions.put(layer.gdObject, motion)
    

    def add(self, layer: GDGameLayer, degrees: float, speed: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.motions.containsKey(layer.gdObject)):
            self.motions.put(layer.gdObject, GDEventForces.Motion())
        motion: Motion = self.motions.get(layer.gdObject)
        motion.vx += math.cos(math.radians(degrees)) * speed
        motion.vy += math.sin(math.radians(degrees)) * speed
    

    def speed(self, layer: GDGameLayer) -> float:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.motions.containsKey(layer.gdObject)):
            return 0.0
        motion: Motion = self.motions.get(layer.gdObject)
        return math.hypot(motion.vx, motion.vy)
    

    def angle(self, layer: GDGameLayer) -> float:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.motions.containsKey(layer.gdObject)):
            return layer.gdObject.ForceAngle()
        motion: Motion = self.motions.get(layer.gdObject)
        return java_frem((360.0 + math.degrees(math.atan2(motion.vy, motion.vx))), 360.0)
    

    def reflectNormal(self, layer: GDGameLayer, nx: float, ny: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.motions.containsKey(layer.gdObject)):
            return
        motion: Motion = self.motions.get(layer.gdObject)
        dot: float = motion.vx * nx + motion.vy * ny
        if dot >= 0.0:
            return
        motion.vx -= 2.0 * dot * nx
        motion.vy -= 2.0 * dot * ny
        motion.xFraction = 0.0
        motion.yFraction = 0.0
    

    def reflect(self, layer: GDGameLayer, horizontal: bool, sign: int) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.motions.containsKey(layer.gdObject)):
            return
        motion: Motion = self.motions.get(layer.gdObject)
        if horizontal:
            motion.vx = float(sign) * abs(motion.vx)
            motion.xFraction = 0.0
        else:
            motion.vy = float(sign) * abs(motion.vy)
            motion.yFraction = 0.0
    

    def stop(self, layer: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.motions.remove(layer.gdObject)
        layer.StopForce()
    

    # throws Exception
    def impulse(self, layer: GDGameLayer, degrees: float, speed: float, elapsed: long) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if elapsed <= 0 or java_predicate(layer, "isDestroyed"):
            return
        if not (self.motions.containsKey(layer.gdObject)):
            self.motions.put(layer.gdObject, GDEventForces.Motion())
        motion: Motion = self.motions.get(layer.gdObject)
        distance: float = speed * float(elapsed) / 1000.0
        self.advance(layer, motion, math.cos(math.radians(degrees)) * distance, math.sin(math.radians(degrees)) * distance, elapsed)
    

    def component(self, layer: GDGameLayer, horizontal: bool, frame: long) -> float:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        motion: Motion = self.motions.get(layer.gdObject)
        if motion is None:
            return 0.0
        base: float = (motion.vx if horizontal else motion.vy)
        if motion.impulseFrame != frame:
            return base
        return base + ((motion.frameX if horizontal else motion.frameY))
    

    def impulseXY_j4(self, layer: GDGameLayer, vx: float, vy: float, elapsed: long) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.moveBy(layer, vx * float(elapsed) / 1000.0, vy * float(elapsed) / 1000.0, elapsed)
    

    def impulseXY_j5(self, layer: GDGameLayer, vx: float, vy: float, elapsed: long, frame: long) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.impulseXY(layer, vx, vy, elapsed)
        motion: Motion = self.motions.get(layer.gdObject)
        if motion.impulseFrame != frame:
            motion.frameX = 0.0
            motion.frameY = 0.0
            motion.impulseFrame = frame
        motion.frameX += vx
        motion.frameY += vy

    def impulseXY(self, *args):
        implementation = __class__.__dict__.get("impulseXY_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().impulseXY(*args)
    

    def moveBy(self, layer: GDGameLayer, dx: float, dy: float, elapsed: long) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.motions.containsKey(layer.gdObject)):
            self.motions.put(layer.gdObject, GDEventForces.Motion())
        self.advance(layer, self.motions.get(layer.gdObject), dx, dy, elapsed)
    

    # throws Exception
    def rotate(self, layer: GDGameLayer, degrees: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.motions.containsKey(layer.gdObject)):
            self.motions.put(layer.gdObject, GDEventForces.Motion())
        motion: Motion = self.motions.get(layer.gdObject)
        motion.angleFraction += degrees
        turn: int = (_jw if (_jw := java_round(motion.angleFraction)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        motion.angleFraction -= float(turn)
        if turn != 0:
            layer.gdObject.setAngle(((int((layer.gdObject.Angle() + turn)) + 32768) % 65536 - 32768), layer)
    

    def advance(self, layer: GDGameLayer, motion: Motion, x: float, y: float, elapsed: long) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        motion.xFraction += x
        motion.yFraction += y
        dx: int = (_jw if (_jw := java_round(motion.xFraction)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        dy: int = (_jw if (_jw := java_round(motion.yFraction)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        motion.xFraction -= float(dx)
        motion.yFraction -= float(dy)
        layer.setPosition(layer.getXP() + dx, layer.getYP() + dy, layer.getZP())
        layer.updateGDObject(elapsed)
    

    # throws Exception
    def step(self, layers: BasicArrayList, elapsed: long) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.util.BasicArrayList import BasicArrayList
        if elapsed <= 0:
            return
        for i in range(0, layers.size()):
            layer: GDGameLayer = layers.get(i)
            if not (self.motions.containsKey(layer.gdObject)) or java_predicate(layer, "isDestroyed"):
                continue
            motion: Motion = self.motions.get(layer.gdObject)
            self.advance(layer, motion, motion.vx * float(elapsed) / 1000.0, motion.vy * float(elapsed) / 1000.0, elapsed)
    

    def reset(self) -> None:
        self.motions.clear()
# from java.util.WeakHashMap import WeakHashMap
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.util.BasicArrayList import BasicArrayList


