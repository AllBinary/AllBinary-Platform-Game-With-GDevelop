# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin


# Fixed-step ground and air motion on a Tiled polygon profile. 
class GDHedgehogMotion:
    class Body:

        def _init_fields(self) -> None:
            if "x" not in vars(self): self.x: float = 0.0
            if "y" not in vars(self): self.y: float = 0.0
            if "vx" not in vars(self): self.vx: float = 0.0
            if "vy" not in vars(self): self.vy: float = 0.0
            if "grounded" not in vars(self): self.grounded: bool = False
            if "placed" not in vars(self): self.placed: bool = False
            if "left" not in vars(self): self.left: bool = False
            if "right" not in vars(self): self.right: bool = False
            if "jump" not in vars(self): self.jump: bool = False
            if "previousJump" not in vars(self): self.previousJump: bool = False
        

        def __init__(self, layer: GDGameLayer) -> None:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            __class__._init_fields(self)
            self.x = layer.getXP()
            self.y = layer.getYP()
    class Profile:

        def _init_fields(self) -> None:
            from java.util.ArrayList import ArrayList
            self.edges: ArrayList[list[int]] = ArrayList()
        

        def __init__(self, encoded: str) -> None:
            __class__._init_fields(self)
            index: int = 0
            while index < len(encoded):
                edge: list[int] = [0] * (4)
                for i in range(0, len(edge)):
                    end: int = java_index_of(encoded, ',', index)
                    edge[i] = java_parse_int(java_substring(encoded, index, end), 10)
                    index = (_jw if (_jw := end + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                self.edges.add(edge)
        

        def support(self, x: float, bottom: float, above: float, below: float) -> float:
            nearest: float = float("inf")
            for i in range(0, self.edges.size()):
                edge: list[int] = self.edges.get(i)
                if x < float(edge[0]) or x >= float(edge[2]):
                    continue
                y: float = float(edge[1]) + java_fdiv((x - float(edge[0])) * float(((_jw if (_jw := edge[3] - edge[1]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))), float(((_jw if (_jw := edge[2] - edge[0]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
                if bottom - above <= y and y <= bottom + below:
                    nearest = java_fmin(nearest, y)
            return nearest

    def _init_fields(self) -> None:
        from java.util.IdentityHashMap import IdentityHashMap
        self.bodies: IdentityHashMap[GDGameLayer, Body] = IdentityHashMap()

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    def body(self, layer: GDGameLayer) -> Body:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.bodies.containsKey(layer)):
            self.bodies.put(layer, GDHedgehogMotion.Body(layer))
        return self.bodies.get(layer)
    

    def reset(self) -> None:
        self.bodies.clear()
    

    def control(self, layer: GDGameLayer, control: str) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        body: Body = self.body(layer)
        if java_equals("Left", control):
            body.left = True
        elif java_equals("Right", control):
            body.right = True
        elif java_equals("Jump", control):
            body.jump = True
    

    @staticmethod
    def approach(value: float, target: float, change: float) -> float:
        return (java_fmin(target, value + change) if value < target else java_fmax(target, value - change))
    

    # throws Exception
    def step(self, layer: GDGameLayer, state: GDInstructionState, profile: Profile, milliseconds: long, name: str, controls: bool, gravity: float, jump: float, maxSpeed: float, fallLimit: float, acceleration: float, airAcceleration: float, friction: float, braking: float, jumpReducer: float, originToFoot: float, sensor: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layout.GDObject import GDObject
        body: Body = self.body(layer)
        anyType: GDObject = layer.gdObject
        foot: float = float(anyType.height)
        if controls:
            body.left |= state.held("Left")
            body.right |= state.held("Right")
            body.jump |= state.held("Space")
        if java_round(body.x) != layer.getXP() or java_round(body.y) != layer.getYP():
            body.x = layer.getXP()
            body.y = layer.getYP()
            body.grounded = False
        if not (body.placed):
            body.y -= foot - originToFoot
            body.placed = True
        direction: int = (_jw if (_jw := ((1 if body.right else 0)) - ((1 if body.left else 0))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if not (body.jump) and body.previousJump and body.vy < -jump * jumpReducer:
            body.vy = -jump * jumpReducer
        steps: int = max(1, java_d2i(math.ceil(float(min(100, milliseconds)) / 8.0)))
        dt: float = (float(min(100, milliseconds)) * 0.001 / float(steps) if float(steps) else java_fdiv(float(min(100, milliseconds)) * 0.001, float(steps)))
        for i in range(0, steps):
            bottom: float = body.y + foot
            rate: float = (((friction if direction == 0 else ((braking if body.vx * float(direction) < 0.0 else acceleration)))) if body.grounded else airAcceleration)
            if direction != 0 or body.grounded:
                body.vx = GDHedgehogMotion.approach(body.vx, float(direction) * maxSpeed, rate * dt)
            if body.grounded and body.jump and not (body.previousJump):
                body.vy = -jump
                body.grounded = False
            dx: float = body.vx * dt
            body.x += dx
            body.vy = java_fmin(fallLimit, body.vy + gravity * dt)
            dy: float = body.vy * dt
            snap: float = (java_fmax(3, abs(dx) + 1.0) if body.grounded else 1)
            surface: float = profile.support(body.x + sensor, bottom, snap, java_fmax(snap, dy))
            if body.vy >= 0.0 and Double.isFinite(surface):
                body.y = surface - foot
                body.vy = 0.0
                body.grounded = True
            else:
                body.grounded = False
                body.y += dy
        (getattr(anyType, "setX_j1_2", anyType.setX) if type(anyType).__name__ == "GDObject" else anyType.setX)((_jw if (_jw := java_round(body.x)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        (getattr(anyType, "setY_j1_2", anyType.setY) if type(anyType).__name__ == "GDObject" else anyType.setY)((_jw if (_jw := java_round(body.y)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        layer.updatePosition()
        prefix: str = "__behavior." + (name if name is not None else "null") + "."
        state.variables.set(anyType, (prefix if prefix is not None else "null") + "GroundSpeed", body.vx)
        state.variables.set(anyType, (prefix if prefix is not None else "null") + "SpeedX", body.vx)
        state.variables.set(anyType, (prefix if prefix is not None else "null") + "SpeedY", body.vy)
        state.variables.set(anyType, (prefix if prefix is not None else "null") + "IsOnFloor", body.grounded)
        state.variables.set(anyType, (prefix if prefix is not None else "null") + "IsJumping", not (body.grounded) and body.vy < 0.0)
        state.variables.set(anyType, (prefix if prefix is not None else "null") + "IsLeftKeyPressed", body.left)
        state.variables.set(anyType, (prefix if prefix is not None else "null") + "IsRightKeyPressed", body.right)
        body.previousJump = body.jump
        body.left = False
        body.right = False
        body.jump = False
# from java.util.ArrayList import ArrayList
# from java.util.IdentityHashMap import IdentityHashMap
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.GDObject import GDObject


