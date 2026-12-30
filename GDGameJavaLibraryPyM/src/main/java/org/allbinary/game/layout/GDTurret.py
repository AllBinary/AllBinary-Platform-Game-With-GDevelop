# Generated Code Do Not Modify
# package org.allbinary.game.layout

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin


# Per-instance aiming and post-event movement from the Turret behavior. 
class GDTurret:

    def _init_fields(self) -> None:
        if "name" not in vars(self): self.name: str = None
        if "minimum" not in vars(self): self.minimum: float = 0.0
        if "maximum" not in vars(self): self.maximum: float = 0.0
        if "speedMax" not in vars(self): self.speedMax: float = 0.0
        if "acceleration" not in vars(self): self.acceleration: float = 0.0
        if "deceleration" not in vars(self): self.deceleration: float = 0.0
        if "rotate" not in vars(self): self.rotate: bool = False
        if "origin" not in vars(self): self.origin: float = 0.0
        if "angle_field" not in vars(self): self.angle_field: float = 0.0
        if "speed" not in vars(self): self.speed: float = 0.0
        if "clockwise" not in vars(self): self.clockwise: bool = False
        if "counterClockwise" not in vars(self): self.counterClockwise: bool = False
        if "moved" not in vars(self): self.moved: bool = False
    

    def __init__(self, name: str, minimum: float, maximum: float, speedMax: float, acceleration: float, deceleration: float, rotate: bool) -> None:
        __class__._init_fields(self)
        self.name = name
        self.minimum = minimum
        self.maximum = maximum
        self.speedMax = speedMax
        self.acceleration = acceleration
        self.deceleration = deceleration
        self.rotate = rotate
        self.angle_field = self.limit((minimum + maximum) / 2.0)
        self.origin = (minimum + maximum) / 2.0 - 180.0
    

    @staticmethod
    def degrees(value: float) -> float:
        return value - 360.0 * math.floor(value / 360.0)
    

    def limit(self, value: float) -> float:
        if self.minimum == self.maximum:
            return GDTurret.degrees(value)
        if self.minimum < self.maximum:
            return java_fmax(self.minimum, java_fmin(self.maximum, value))
        return value
    

    def target(self, anyType: GDObject, x: float, y: float) -> float:
        direction: float = math.degrees(math.atan2(y - anyType.Y(), x - anyType.X()))
        return self.origin + GDTurret.degrees(direction - self.origin)
    

    def angle(self) -> float:
        return self.angle_field
    

    def moving(self) -> bool:
        return self.moved
    

    def moveClockwise(self) -> None:
        self.clockwise = True
    

    def moveCounterClockwise(self) -> None:
        self.counterClockwise = True
    

    def moveToward(self, anyType: GDObject, x: float, y: float, margin: float) -> None:
        target: float = self.target(anyType, x, y)
        if self.minimum < self.maximum:
            if self.angle_field > target + margin:
                self.moveCounterClockwise()
            if self.angle_field < target - margin:
                self.moveClockwise()
        elif self.minimum == self.maximum:
            if GDTurret.degrees(180.0 + target - self.angle_field) < 180.0 - margin:
                self.moveCounterClockwise()
            if GDTurret.degrees(180.0 + self.angle_field - target) < 180.0 - margin:
                self.moveClockwise()
    

    def aimToward(self, layer: GDGameLayer, x: float, y: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.aim(layer, self.target(layer.gdObject, x, y))
    

    def aim(self, layer: GDGameLayer, value: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.angle_field = self.limit(value)
        if self.rotate:
            layer.gdObject.setAngle(((java_d2i(self.angle_field) + 32768) % 65536 - 32768), layer)
    

    def step(self, layer: GDGameLayer, elapsedMillis: long) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        seconds: float = float(elapsedMillis) / 1000.0
        if self.clockwise == self.counterClockwise:
            if self.speed > 0.0:
                self.speed = java_fmax(0, self.speed - self.deceleration * seconds)
            elif self.speed < 0.0:
                self.speed = java_fmin(0, self.speed + self.deceleration * seconds)
        else:
            self.speed += ((self.acceleration if self.clockwise else -self.acceleration)) * seconds
            self.speed = java_fmax(-self.speedMax, java_fmin(self.speedMax, self.speed))
        self.aim(layer, self.angle_field + self.speed * seconds)
        self.moved = self.speed != 0.0
        self.clockwise = False
        self.counterClockwise = False
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer


