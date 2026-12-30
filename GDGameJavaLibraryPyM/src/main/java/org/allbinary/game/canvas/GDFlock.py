# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from java.lang.JavaRuntimeStatic import JavaSwitchBreak, JAVA_SWITCH_BREAK


# Integrates one flock per object collection. All steering uses the same pre-step positions. 
class GDFlock:
    class Bird:

        def _init_fields(self) -> None:
            if "x" not in vars(self): self.x: float = 0.0
            if "y" not in vars(self): self.y: float = 0.0
            if "vx" not in vars(self): self.vx: float = 0.0
            if "vy" not in vars(self): self.vy: float = 0.0
            if "ax" not in vars(self): self.ax: float = 0.0
            if "ay" not in vars(self): self.ay: float = 0.0
            if "requestX" not in vars(self): self.requestX: float = 0.0
            if "requestY" not in vars(self): self.requestY: float = 0.0
            self.speed: float = 360.0
            self.acceleration: float = 360.0
            self.cohesion: float = 1.0
            self.separation: float = 10.0
            self.alignment: float = 1.0
            self.cohesionRadius: float = 64.0
            self.separationRadius: float = 32.0
            self.alignmentRadius: float = 48.0
            self.rotate: bool = True
            if "configured" not in vars(self): self.configured: bool = False
            if "changed" not in vars(self): self.changed: int = 0

        def __init__(self) -> None:
            __class__._init_fields(self)
        

        def point(self, dx: float, dy: float, weight: float) -> None:
            length: float = math.hypot(dx, dy)
            if length > 0.0:
                self.requestX += (weight * dx / length if length else java_fdiv(weight * dx, length))
                self.requestY += (weight * dy / length if length else java_fdiv(weight * dy, length))
        

        def steer(self, neighbors: list[Bird], size: int) -> None:
            separateX: float = 0.0
            separateY: float = 0.0
            alignX: float = 0.0
            alignY: float = 0.0
            gatherX: float = 0.0
            gatherY: float = 0.0
            close: float = self.separationRadius * self.separationRadius
            parallel: float = self.alignmentRadius * self.alignmentRadius
            gather: float = self.cohesionRadius * self.cohesionRadius
            for i in range(0, size):
                other: Bird = neighbors[i]
                if other is self:
                    continue
                dx: float = other.x - self.x
                dy: float = other.y - self.y
                distance: float = dx * dx + dy * dy
                if distance < close and distance > 0.0:
                    separateX -= (dx / distance if distance else java_fdiv(dx, distance))
                    separateY -= (dy / distance if distance else java_fdiv(dy, distance))
                if distance < parallel:
                    alignX += other.vx
                    alignY += other.vy
                if distance < gather:
                    gatherX += dx
                    gatherY += dy
            self.point(separateX, separateY, self.separation)
            self.point(alignX, alignY, self.alignment)
            self.point(gatherX, gatherY, self.cohesion)
            desired: float = math.hypot(self.requestX, self.requestY)
            factor: float = ((self.speed / desired if desired else java_fdiv(self.speed, desired)) if desired > 0.0 else 0)
            self.ax = self.requestX * factor - self.vx
            self.ay = self.requestY * factor - self.vy
            length: float = math.hypot(self.ax, self.ay)
            if length > self.acceleration:
                self.ax *= (self.acceleration / length if length else java_fdiv(self.acceleration, length))
                self.ay *= (self.acceleration / length if length else java_fdiv(self.acceleration, length))
            self.requestX = 0.0
            self.requestY = 0.0
        

        # throws Exception
        def move(self, layer: GDGameLayer, seconds: float) -> None:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.game.layout.GDObject import GDObject
            oldX: float = self.vx
            oldY: float = self.vy
            self.vx += self.ax * seconds
            self.vy += self.ay * seconds
            length: float = math.hypot(self.vx, self.vy)
            if length > self.speed:
                self.vx *= (self.speed / length if length else java_fdiv(self.speed, length))
                self.vy *= (self.speed / length if length else java_fdiv(self.speed, length))
            self.x += (oldX + self.vx) * seconds * 0.5
            self.y += (oldY + self.vy) * seconds * 0.5
            anyType: GDObject = layer.gdObject
            (getattr(anyType, "setX_j1_2", anyType.setX) if type(anyType).__name__ == "GDObject" else anyType.setX)((_jw if (_jw := java_round(self.x)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            (getattr(anyType, "setY_j1_2", anyType.setY) if type(anyType).__name__ == "GDObject" else anyType.setY)((_jw if (_jw := java_round(self.y)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if self.rotate and length > 0.0:
                heading: int = ((int(math.floorMod((_jw if (_jw := java_round(math.degrees(math.atan2(self.vy, self.vx)))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 360)) + 32768) % 65536 - 32768)
                if len(layer.worldImage) > 0:
                    anyType.setAngle(heading)
                else:
                    anyType.setAngle(heading, layer)
            layer.updatePosition()

    def _init_fields(self) -> None:
        from java.util.IdentityHashMap import IdentityHashMap
        from java.util.WeakHashMap import WeakHashMap
        self.flock: WeakHashMap[GDGameLayer, Bird] = WeakHashMap()
        self.stepped: IdentityHashMap[BasicArrayList, int] = IdentityHashMap()
        self.birds: list[Bird] = [None] * (0)

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    def bird(self, layer: GDGameLayer) -> Bird:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.flock.containsKey(layer)):
            bird: Bird = GDFlock.Bird()
            bird.x = layer.getXP()
            bird.y = layer.getYP()
            self.flock.put(layer, bird)
        return self.flock.get(layer)
    

    def set(self, layer: GDGameLayer, key: str, value: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        bird: Bird = self.bird(layer)
        bird.changed |= GDFlock.settingMask(key)
        GDFlock.apply(bird, key, value)
    

    @staticmethod
    def settingMask(key: str) -> int:
        switch_value = key
        if switch_value in ("MaxSpeed",):
                return 1
        elif switch_value in ("MaxAcceleration",):
                return 2
        elif switch_value in ("AlignmentWeight",):
                return 4
        elif switch_value in ("SeparationWeight",):
                return 8
        elif switch_value in ("CohesionWeight",):
                return 16
        elif switch_value in ("AlignmentRadius",):
                return 32
        elif switch_value in ("SeparationRadius",):
                return 64
        elif switch_value in ("CohesionRadius",):
                return 128
        else:
                return 0
    

    def needsConfiguration(self, layer: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return not (self.bird(layer).configured)
    

    def initial(self, layer: GDGameLayer, key: str, value: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        bird: Bird = self.bird(layer)
        if (bird.changed & GDFlock.settingMask(key)) == 0:
            GDFlock.apply(bird, key, value)
    

    @staticmethod
    def apply(bird: Bird, key: str, value: float) -> None:
        switch_value = key
        try:
            if switch_value in ("MaxSpeed",):
                    bird.speed = java_fmax(0, value)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("MaxAcceleration",):
                    bird.acceleration = java_fmax(0, value)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("AlignmentWeight",):
                    bird.alignment = value
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("SeparationWeight",):
                    bird.separation = value
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("CohesionWeight",):
                    bird.cohesion = value
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("AlignmentRadius",):
                    bird.alignmentRadius = java_fmax(0, value)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("SeparationRadius",):
                    bird.separationRadius = java_fmax(0, value)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("CohesionRadius",):
                    bird.cohesionRadius = java_fmax(0, value)
                    raise JAVA_SWITCH_BREAK
        except JavaSwitchBreak:
            pass
    

    def seek_j3(self, layer: GDGameLayer, target: GDGameLayer, weight: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.seek(layer, target.gdObject.CenterX(), target.gdObject.CenterY(), weight)
    

    def seek_j4(self, layer: GDGameLayer, x: float, y: float, weight: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.bird(layer).point(x - layer.gdObject.CenterX(), y - layer.gdObject.CenterY(), weight)

    def seek(self, *args):
        implementation = __class__.__dict__.get("seek_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().seek(*args)
    

    def avoid(self, layer: GDGameLayer, x: float, y: float, radius: float, weight: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        bird: Bird = self.bird(layer)
        speed: float = math.hypot(bird.vx, bird.vy)
        if speed == 0.0 or radius <= 0.0:
            return
        dx: float = x - layer.gdObject.CenterX()
        dy: float = y - layer.gdObject.CenterY()
        distance: float = ((bird.vy * dx - bird.vx * dy) / speed if speed else java_fdiv((bird.vy * dx - bird.vx * dy), speed))
        if distance > 0.0 and distance < radius:
            bird.point(-dy, dx, weight)
        elif distance < 0.0 and distance > -radius:
            bird.point(dy, -dx, weight)
    

    # throws Exception
    def step(self, layers: BasicArrayList, frame: long, elapsed: long, rotate: bool) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.util.BasicArrayList import BasicArrayList
        if self.stepped.containsKey(layers) and self.stepped.get(layers) == frame:
            return
        self.stepped.put(layers, frame)
        size: int = layers.size()
        if len(self.birds) < size:
            self.birds = [None] * (size)
        for i in range(0, size):
            layer: GDGameLayer = layers.get(i)
            bird: Bird = self.bird(layer)
            if layer.getXP() != java_round(bird.x):
                bird.x = layer.getXP()
            if layer.getYP() != java_round(bird.y):
                bird.y = layer.getYP()
            bird.rotate = rotate
            bird.configured = True
            self.birds[i] = bird
        for i in range(0, size):
            self.birds[i].steer(self.birds, size)
        seconds: float = float(max(0, elapsed)) * 0.001
        for i in range(0, size):
            self.birds[i].move(layers.get(i), seconds)
    

    def remove(self, layer: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.flock.remove(layer)
    

    def clear(self) -> None:
        self.flock.clear()
        self.stepped.clear()
        self.birds = [None] * (0)
# from java.util.IdentityHashMap import IdentityHashMap
# from java.util.WeakHashMap import WeakHashMap
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.util.BasicArrayList import BasicArrayList


