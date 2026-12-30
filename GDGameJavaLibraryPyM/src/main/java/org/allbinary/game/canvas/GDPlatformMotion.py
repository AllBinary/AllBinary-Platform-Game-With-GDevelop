# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin


# Rectangular GDevelop platforms and per-instance motion in scene coordinates. 
class GDPlatformMotion:
    WHOLE_OBJECT: list[int] = [0] * (0)
    class Body:

        def _init_fields(self) -> None:
            self.controls: list[str] = [None] * (0)
            if "vx" not in vars(self): self.vx: float = 0.0
            if "vy" not in vars(self): self.vy: float = 0.0
            if "remainderX" not in vars(self): self.remainderX: float = 0.0
            if "remainderY" not in vars(self): self.remainderY: float = 0.0
            if "grounded" not in vars(self): self.grounded: bool = False
            if "footOrigin" not in vars(self): self.footOrigin: bool = False
            self.graceMillis: int = -1
            if "remainingMillis" not in vars(self): self.remainingMillis: int = 0
            self.initialStep: bool = True
            if "paused" not in vars(self): self.paused: bool = False
            self.canJump: bool = True
            if "jump" not in vars(self): self.jump: bool = False
            if "jumpHeld" not in vars(self): self.jumpHeld: bool = False
            if "touchJumpHeld" not in vars(self): self.touchJumpHeld: bool = False
            if "jumpSpeed" not in vars(self): self.jumpSpeed: float = 0.0
            if "customJumpSpeed" not in vars(self): self.customJumpSpeed: bool = False
            if "evaluator" not in vars(self): self.evaluator: bool = False
            if "customSustain" not in vars(self): self.customSustain: bool = False
            self.gravity: float = 1000.0
            self.maxFall: float = 700.0
            if "customGravity" not in vars(self): self.customGravity: bool = False
            if "customMaxFall" not in vars(self): self.customMaxFall: bool = False
            if "flightTime" not in vars(self): self.flightTime: float = 0.0
            if "flightSpeed" not in vars(self): self.flightSpeed: float = 0.0
            if "flightSustain" not in vars(self): self.flightSustain: float = 0.0
            if "sustainLeft" not in vars(self): self.sustainLeft: float = 0.0
            if "sustainDuration" not in vars(self): self.sustainDuration: float = 0.0
            if "diving" not in vars(self): self.diving: bool = False
            if "requestDive" not in vars(self): self.requestDive: bool = False
            if "dashHeld" not in vars(self): self.dashHeld: bool = False
            if "dashing" not in vars(self): self.dashing: bool = False
            self.dashReady: bool = True
            self.facing: int = 1
            if "dashTime" not in vars(self): self.dashTime: float = 0.0
            if "dashInitial" not in vars(self): self.dashInitial: float = 0.0
            if "dashAcceleration" not in vars(self): self.dashAcceleration: float = 0.0
            if "dashMax" not in vars(self): self.dashMax: float = 0.0
            if "dashGravity" not in vars(self): self.dashGravity: float = 0.0
            if "minDuration" not in vars(self): self.minDuration: float = 0.0
            if "maxDuration" not in vars(self): self.maxDuration: float = 0.0
            if "diveSpeed" not in vars(self): self.diveSpeed: float = 0.0
            if "diveGravity" not in vars(self): self.diveGravity: float = 0.0
            if "diveLimit" not in vars(self): self.diveLimit: float = 0.0
            if "move" not in vars(self): self.move: int = 0
            self.speedLimit: float = float(-1)
            if "maxSpeed" not in vars(self): self.maxSpeed: float = 0.0
            if "ignoreControls" not in vars(self): self.ignoreControls: bool = False
            if "jumpThrough" not in vars(self): self.jumpThrough: bool = False
            if "climbing" not in vars(self): self.climbing: bool = False
            if "grabLadder" not in vars(self): self.grabLadder: bool = False
            if "climb" not in vars(self): self.climb: int = 0

        def __init__(self) -> None:
            __class__._init_fields(self)

    def _init_fields(self) -> None:
        from java.util.ArrayList import ArrayList
        from java.util.IdentityHashMap import IdentityHashMap
        from java.util.WeakHashMap import WeakHashMap
        self.bodies: WeakHashMap[GDGameLayer, Body] = WeakHashMap()
        self.bounds: IdentityHashMap[BasicArrayList, list[int]] = IdentityHashMap()
        self.surfaces: ArrayList[BasicArrayList] = ArrayList()
        self.ladders: ArrayList[BasicArrayList] = ArrayList()

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    def body(self, layer: GDGameLayer) -> Body:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.bodies.containsKey(layer)):
            self.bodies.put(layer, GDPlatformMotion.Body())
        return self.bodies.get(layer)
    

    def reset(self) -> None:
        self.surfaces.clear()
        self.ladders.clear()
        self.bodies.clear()
        self.bounds.clear()
    

    def beginFrame(self) -> None:
        self.surfaces.clear()
        self.ladders.clear()
    

    def addLadders_j1(self, platforms: BasicArrayList) -> None:
        from org.allbinary.util.BasicArrayList import BasicArrayList
        self.ladders.add(platforms)
    

    def addLadders_j2(self, platforms: BasicArrayList, rectangles: list[int]) -> None:
        from org.allbinary.util.BasicArrayList import BasicArrayList
        self.addLadders(platforms)
        self.bounds.put(platforms, rectangles)

    def addLadders(self, *args):
        implementation = __class__.__dict__.get("addLadders_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().addLadders(*args)
    

    # throws Exception
    def addJumpThroughTiles(self, platforms: BasicArrayList, rectangles: list[int]) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.util.BasicArrayList import BasicArrayList
        self.addSurfaces(platforms, rectangles)
        for i in range(0, platforms.size()):
            self.jumpThrough(platforms.get(i), True)
    

    def onLadder(self, layer: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return self.body(layer).climbing
    

    # throws Exception
    def nearLadder(self, layer: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.util.BasicArrayList import BasicArrayList
        mid: int = layer.getXP() + java_idiv(layer.gdObject.width, 2)
        for list_ in self.ladders:
            for i in range(0, list_.size()):
                ladder: GDGameLayer = list_.get(i)
                if java_predicate(ladder, "isDestroyed"):
                    continue
                if self.bounds.containsKey(list_):
                    rectangles: list[int] = self.bounds.get(list_)
                    for r in range(0, len(rectangles), 4):
                        left: int = ladder.getXP() + rectangles[r]
                        top: int = ladder.getYP() + rectangles[r + 1]
                        if mid >= left and mid < (_jw if (_jw := left + rectangles[r + 2]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) and layer.getY2() > top and layer.getYP() < (_jw if (_jw := top + rectangles[r + 3]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
                            return True
                    continue
                if mid >= ladder.getXP() and mid < ladder.getX2() and layer.getY2() > ladder.getYP() and layer.getYP() < ladder.getY2():
                    return True
        return False
    

    def addSurfaces_j1(self, platforms: BasicArrayList) -> None:
        from org.allbinary.util.BasicArrayList import BasicArrayList
        self.surfaces.add(platforms)
    

    def contains(self, target: GDGameLayer, x: int, y: int) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.util.BasicArrayList import BasicArrayList
        for list_ in self.bounds.keySet():
            if not (list_.contains(target)):
                continue
            rectangles: list[int] = self.bounds.get(list_)
            for r in range(0, len(rectangles), 4):
                left: int = target.getXP() + rectangles[r]
                top: int = target.getYP() + rectangles[r + 1]
                if x >= left and x < (_jw if (_jw := left + rectangles[r + 2]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) and y >= top and y < (_jw if (_jw := top + rectangles[r + 3]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
                    return True
            return False
        return x >= target.getXP() and x < target.getX2() and y >= target.getYP() and y < target.getY2()
    

    def addSurfaces_j2(self, platforms: BasicArrayList, rectangles: list[int]) -> None:
        from org.allbinary.util.BasicArrayList import BasicArrayList
        self.addSurfaces(platforms)
        self.bounds.put(platforms, rectangles)

    def addSurfaces(self, *args):
        implementation = __class__.__dict__.get("addSurfaces_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().addSurfaces(*args)
    

    def falling(self, layer: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return self.body(layer).vy > 0.0
    

    def grounded(self, layer: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return self.body(layer).grounded
    

    def markFootOrigin(self, layer: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.body(layer).footOrigin = True
    

    def canJump(self, layer: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        body: Body = self.body(layer)
        return not (body.paused) and (body.canJump or body.remainingMillis > 0)
    

    def allowJump(self, layer: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.body(layer).canJump = True
    

    def jumpSpeed_j1(self, layer: GDGameLayer) -> float:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return self.body(layer).jumpSpeed
    

    # throws Exception
    def configureEvaluator(self, characters: BasicArrayList, gravity: float, maxFall: float, maxSpeed: float, sustain: float, height: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.util.BasicArrayList import BasicArrayList
        for index in range(0, characters.size()):
            layer: GDGameLayer = characters.get(index)
            body: Body = self.body(layer)
            if body.evaluator:
                continue
            body.evaluator = True
            body.gravity = gravity
            body.maxFall = maxFall
            body.maxSpeed = maxSpeed
            self.setJumpSustain(layer, sustain)
            self.jumpHeight(layer, height)
    

    def gravity_j1(self, layer: GDGameLayer) -> float:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return self.body(layer).gravity
    

    def maxFall_j1(self, layer: GDGameLayer) -> float:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return self.body(layer).maxFall
    

    def sustain_j1(self, layer: GDGameLayer) -> float:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return self.body(layer).sustainDuration
    

    def gravity_j2(self, layer: GDGameLayer, value: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        body: Body = self.body(layer)
        body.gravity = java_fmax(0, value)
        body.customGravity = True

    def gravity(self, *args):
        implementation = __class__.__dict__.get("gravity_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().gravity(*args)
    

    def maxFall_j2(self, layer: GDGameLayer, value: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        body: Body = self.body(layer)
        body.maxFall = java_fmax(0, value)
        body.customMaxFall = True

    def maxFall(self, *args):
        implementation = __class__.__dict__.get("maxFall_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().maxFall(*args)
    

    def sustain_j2(self, layer: GDGameLayer, value: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        body: Body = self.body(layer)
        body.sustainDuration = java_fmax(0, value)
        body.customSustain = True

    def sustain(self, *args):
        implementation = __class__.__dict__.get("sustain_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().sustain(*args)
    

    def jumpHeight(self, layer: GDGameLayer, height: float) -> None:
        from org.allbinary.game.canvas.GDPlatformerTrajectory import GDPlatformerTrajectory
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        body: Body = self.body(layer)
        self.jumpSpeed(layer, GDPlatformerTrajectory.speedForHeight(height, body.sustainDuration, body.gravity, body.maxFall))
    

    def drawJump(self, layer: GDGameLayer, painter: GDPrimitiveDrawing) -> None:
        from org.allbinary.game.canvas.GDPlatformerTrajectory import GDPlatformerTrajectory
        from org.allbinary.game.canvas.GDPlatformerTrajectory import GDPlatformerTrajectory
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layer.GDPrimitiveDrawing import GDPrimitiveDrawing
        body: Body = self.body(layer)
        frequency: int = 30
        samples: int = (_jw if (_jw := 3 * frequency) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        x: list[int] = [0] * (samples)
        held: list[int] = [0] * (samples)
        released: list[int] = [0] * (samples)
        speed: float = self.maximumSpeed(layer)
        for index in range(0, samples):
            time: float = (float(index) / float(frequency) if float(frequency) else java_fdiv(float(index), float(frequency)))
            x[index] = (_jw if (_jw := java_round(speed * time)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            held[index] = int(java_round(GDPlatformerTrajectory.jumpY(time, body.sustainDuration, body.jumpSpeed, body.gravity, body.maxFall)))
            released[index] = int(java_round(GDPlatformerTrajectory.jumpY(time, 0.0, body.jumpSpeed, body.gravity, body.maxFall)))
        painter.drawBand(x, held, released)
    

    def evaluateJump(self, layer: GDGameLayer, property: str, value: float, sustain: float) -> float:
        from org.allbinary.game.canvas.GDPlatformerTrajectory import GDPlatformerTrajectory
        from org.allbinary.game.canvas.GDPlatformerTrajectory import GDPlatformerTrajectory
        from org.allbinary.game.canvas.GDPlatformerTrajectory import GDPlatformerTrajectory
        from org.allbinary.game.canvas.GDPlatformerTrajectory import GDPlatformerTrajectory
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        body: Body = self.body(layer)
        speed: float = body.jumpSpeed
        if java_equals(property, "JumpY"):
            return GDPlatformerTrajectory.jumpY(value, sustain, speed, body.gravity, body.maxFall)
        if java_equals(property, "JumpPeakTime") or java_equals(property, "JumpPeakY"):
            peak: float = GDPlatformerTrajectory.peakTime(sustain, speed, body.gravity, body.maxFall)
            return (peak if java_equals(property, "JumpPeakTime") else GDPlatformerTrajectory.jumpY(peak, sustain, speed, body.gravity, body.maxFall))
        return GDPlatformerTrajectory.crossingTime(value, java_equals(property, "JumpDownTime"), sustain, speed, body.gravity, body.maxFall)
    

    def jumpSpeed_j2(self, layer: GDGameLayer, value: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        body: Body = self.body(layer)
        body.jumpSpeed = java_fmax(0, value)
        body.customJumpSpeed = True

    def jumpSpeed(self, *args):
        implementation = __class__.__dict__.get("jumpSpeed_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().jumpSpeed(*args)
    

    def coyoteTime(self, layer: GDGameLayer, seconds: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        body: Body = self.body(layer)
        if body.initialStep:
            body.canJump = False
        body.graceMillis = max(0, java_round(seconds * 1000.0))
    

    def canCoyoteJump(self, layer: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return self.body(layer).remainingMillis > 0
    

    def jumping(self, layer: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return not (self.onLadder(layer)) and self.body(layer).vy < 0.0
    

    def hasBodies(self) -> bool:
        return not (java_predicate(self.bodies, "isEmpty"))
    

    def usesLayerBounds(self, layer: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return self.bodies.containsKey(layer) and self.body(layer).maxSpeed > 0.0
    

    def horizontalSpeed(self, layer: GDGameLayer) -> float:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return self.body(layer).vx
    

    def moving(self, layer: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        body: Body = self.body(layer)
        return body.vx != 0.0 or body.vy != 0.0 or body.move != 0
    

    def movingEvenALittle(self, layer: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        body: Body = self.body(layer)
        return body.vx != 0.0 or body.vy != 0.0
    

    def setMaximumSpeed(self, layer: GDGameLayer, value: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        setattr((_jt0 := self.body(layer)), "speedLimit", java_fmax(0, value))
    

    def maximumSpeed(self, layer: GDGameLayer) -> float:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        body: Body = self.body(layer)
        return (body.speedLimit if body.speedLimit >= 0.0 else body.maxSpeed)
    

    def ignoreControls(self, layer: GDGameLayer, ignore: bool) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.body(layer).ignoreControls = ignore
    

    def jumpThrough(self, layer: GDGameLayer, jumpThrough: bool) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.body(layer).jumpThrough = jumpThrough
    

    def active(self, layer: GDGameLayer, active: bool) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.body(layer).paused = not (active)
    

    def configureDive(self, layer: GDGameLayer, speed: float, gravity: float, limit: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        body: Body = self.body(layer)
        body.diveSpeed = speed
        body.diveGravity = gravity
        body.diveLimit = limit
    

    def configureDash(self, layer: GDGameLayer, initial: float, acceleration: float, maximum: float, gravity: float, minimumTime: float, maximumTime: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        body: Body = self.body(layer)
        body.dashInitial = initial
        body.dashAcceleration = acceleration
        body.dashMax = maximum
        body.dashGravity = gravity
        body.minDuration = minimumTime
        body.maxDuration = maximumTime
    

    def dash(self, layer: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.body(layer).dashHeld = True
    

    def dive(self, layer: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        body: Body = self.body(layer)
        if not (body.paused) and not (body.grounded) and not (body.diving) and body.vy != 0.0:
            body.requestDive = True
    

    def setJumpSustain(self, layer: GDGameLayer, seconds: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        body: Body = self.body(layer)
        if not (body.customSustain):
            body.sustainDuration = java_fmax(0, seconds)
    

    def mapControls(self, layer: GDGameLayer, up: str, left: str, down: str, right: str, jump: str) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.body(layer).controls = [up, left, down, right, jump]
    

    def remappedControls(self, layer: GDGameLayer, state: GDInstructionState, defaults: bool) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        body: Body = self.body(layer)
        if len(body.controls) == 0:
            if defaults:
                self.defaultControls(layer, state)
            return
        if body.ignoreControls or body.paused:
            return
        if state.held(body.controls[0]):
            self.control(layer, "Up")
        if state.held(body.controls[1]):
            self.control(layer, "Left")
        if state.held(body.controls[2]):
            self.control(layer, "Down")
        if state.held(body.controls[3]):
            self.control(layer, "Right")
        body.jumpHeld = state.held(body.controls[4])
        if state.justPressed(body.controls[4]):
            self.control(layer, "Jump")
    

    def defaultControls(self, layer: GDGameLayer, state: GDInstructionState) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        body: Body = self.body(layer)
        if body.ignoreControls or body.paused:
            return
        if not (java_predicate(self.ladders, "isEmpty")):
            if state.held("Up"):
                self.control(layer, "Up")
            if state.held("Down"):
                self.control(layer, "Down")
        if state.held("Left"):
            self.control(layer, "Left")
        if state.held("Right"):
            self.control(layer, "Right")
        body.jumpHeld = state.held("Space") or state.held("Up") or state.held("LShift")
        if state.justPressed("Space") or state.justPressed("Up") or state.justPressed("LShift"):
            self.control(layer, "Jump")
    

    def touchControls(self, layer: GDGameLayer, state: GDInstructionState, mapper: str, sticks: BasicArrayList, buttons: BasicArrayList) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.util.BasicArrayList import BasicArrayList
        body: Body = self.body(layer)
        if body.paused or not (state.enabled(layer, mapper)):
            body.touchJumpHeld = False
            return
        for i in range(0, sticks.size()):
            stick: GDGameLayer = sticks.get(i)
            if state.joystick(stick, False) <= 0.2:
                continue
            direction: float = state.joystick(stick, True)
            angle: float = abs(direction)
            if angle < 67.5:
                self.control(layer, "Right")
            if angle > 112.5:
                self.control(layer, "Left")
            if not (java_predicate(self.ladders, "isEmpty")) and angle > 22.5 and angle < 157.5:
                self.control(layer, ("Up" if direction < 0.0 else "Down"))
            break
        pressed: bool = state.pressingAny(buttons)
        if pressed and not (body.touchJumpHeld):
            self.control(layer, "Jump")
        body.touchJumpHeld = pressed
        body.jumpHeld |= pressed
    

    def control(self, layer: GDGameLayer, command: str) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        body: Body = self.body(layer)
        if ("Jump".lower() == str(command).lower()):
            body.jump = True
            body.jumpHeld = True
        if ("Ladder".lower() == str(command).lower()):
            body.grabLadder = True
        if ("Up".lower() == str(command).lower()):
            body.climb = -1
        if ("Down".lower() == str(command).lower()):
            body.climb = 1
        if ("Right".lower() == str(command).lower()):
            body.move = body.move + 1 if body.move != 2147483647 else -2147483648
        if ("Left".lower() == str(command).lower()):
            body.move = body.move - 1 if body.move != -2147483648 else 2147483647
    

    # throws Exception
    def step(self, layer: GDGameLayer, elapsed: long, gravity: float, maxFall: float, jump: float, maxSpeed: float, acceleration: float, deceleration: float) -> None:
        from org.allbinary.game.canvas.GDPlatformerTrajectory import GDPlatformerTrajectory
        from org.allbinary.game.canvas.GDPlatformerTrajectory import GDPlatformerTrajectory
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layer.GDMutableGrid import GDMutableGrid
        from org.allbinary.game.layer.GDMarchingField import GDMarchingField
        from org.allbinary.util.BasicArrayList import BasicArrayList
        if elapsed <= 0 or java_predicate(layer, "isDestroyed"):
            return
        body: Body = self.body(layer)
        if not (body.customJumpSpeed):
            body.jumpSpeed = jump
        if not (body.customGravity):
            body.gravity = gravity
        if not (body.customMaxFall):
            body.maxFall = maxFall
        if body.paused:
            return
        body.maxSpeed = maxSpeed
        limit: float = self.maximumSpeed(layer)
        seconds: float = float(min(elapsed, 100)) / 1000.0
        if body.remainingMillis > 0:
            body.remainingMillis = max(0, (_jw if (_jw := body.remainingMillis - elapsed) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000))
        ladder: bool = (not (java_predicate(self.ladders, "isEmpty")) and (body.climbing or body.grabLadder or body.climb != 0)) and self.nearLadder(layer)
        body.climbing = ladder and (not (body.jump) or body.climb != 0)
        body.grabLadder = False
        if body.climbing:
            body.jump = False
            body.canJump = True
            body.sustainLeft = 0.0
        takingOff: bool = (body.canJump or body.remainingMillis > 0) and body.jump
        if takingOff:
            body.remainingMillis = 0
            body.vy = -body.jumpSpeed
            if body.evaluator:
                body.flightTime = 0.0
                body.flightSpeed = body.jumpSpeed
                body.flightSustain = body.sustainDuration
            body.sustainLeft = body.sustainDuration
            body.canJump = False
        body.jump = False
        if not (body.dashing) and body.move != 0:
            body.facing = (-1 if body.move < 0 else 1)
        if body.dashHeld and body.dashReady and body.maxDuration > 0.0:
            body.dashReady = False
            body.dashing = True
            body.dashTime = 0.0
            body.vx = float(body.facing) * body.dashInitial
            body.vy = 0.0
            body.remainderY = 0.0
        if body.dashing and (body.requestDive or body.dashTime >= body.maxDuration or (not (body.dashHeld) and body.dashTime >= body.minDuration)):
            body.dashing = False
        if not (body.dashHeld) and body.grounded and not (body.dashing):
            body.dashReady = True
        body.dashHeld = False
        if body.dashing:
            body.dashTime += seconds
            body.vx = float(body.facing) * java_fmin(body.dashMax, abs(body.vx) + body.dashAcceleration * seconds)
        elif body.move != 0:
            body.vx = java_fmax(-limit, java_fmin(limit, body.vx + math.signum(body.move) * acceleration * seconds))
        else:
            body.vx = math.signum(body.vx) * java_fmax(0, abs(body.vx) - deceleration * seconds)
        body.move = 0
        if body.requestDive and body.diveLimit > 0.0:
            body.diving = True
            body.remainingMillis = 0
            body.canJump = False
            body.vy = body.diveSpeed
            body.remainderY = 0.0
        body.requestDive = False
        if not (body.jumpHeld) and body.evaluator:
            body.flightSustain = java_fmin(body.flightTime, body.flightSustain)
        if not (body.jumpHeld) or body.vy >= 0.0 or body.dashing or body.diving:
            body.sustainLeft = 0.0
        body.jumpHeld = False
        sustained: float = java_fmin(seconds, body.sustainLeft)
        body.sustainLeft -= sustained
        body.remainderX += body.vx * seconds
        if body.evaluator and body.flightSpeed > 0.0 and not (body.diving) and not (body.dashing) and not (body.climbing):
            before: float = GDPlatformerTrajectory.jumpY(body.flightTime, body.flightSustain, body.flightSpeed, body.gravity, body.maxFall)
            body.flightTime += seconds
            after: float = GDPlatformerTrajectory.jumpY(body.flightTime, body.flightSustain, body.flightSpeed, body.gravity, body.maxFall)
            body.vy = ((after - before) / seconds if seconds else java_fdiv((after - before), seconds))
            body.remainderY += after - before
        else:
            body.flightSpeed = 0.0
            body.vy = (java_fmin(body.diveLimit, body.vy + body.diveGravity * seconds) if body.diving else java_fmin(body.maxFall, body.vy + ((body.dashGravity if body.dashing else body.gravity)) * (seconds - sustained)))
            if body.climbing:
                body.vy = float(body.climb) * limit
            body.remainderY += body.vy * seconds
        body.climb = 0
        dx: int = java_d2i(body.remainderX)
        dy: int = java_d2i(body.remainderY)
        body.remainderX -= float(dx)
        body.remainderY -= float(dy)
        x: int = layer.getXP() + dx
        y: int = layer.getYP() + dy
        height: int = layer.getY2() - layer.getYP()
        wasGrounded: bool = body.grounded
        body.grounded = False
        for platforms in self.surfaces:
            fixed: list[int] = self.bounds.getOrDefault(platforms, GDPlatformMotion.WHOLE_OBJECT)
            for i in range(0, platforms.size()):
                platform: GDGameLayer = platforms.get(i)
                if platform is layer or java_predicate(platform, "isDestroyed"):
                    continue
                field: bool = platform.field is not GDMarchingField.EMPTY
                grid: bool = platform.grid is not GDMutableGrid.EMPTY
                rectangles: list[int] = (platform.field.hitboxes() if field else (platform.grid.bounds if grid else fixed))
                whole: bool = len(rectangles) == 0
                if (field or grid) and whole:
                    continue
                for r in range(0, max(4, len(rectangles)), 4):
                    left: int = ((0 if field else platform.getXP())) + ((0 if whole else rectangles[r]))
                    right: int = (platform.getX2() if whole else (_jw if (_jw := left + rectangles[r + 2]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if x >= right or layer.getX2() + dx <= left:
                        continue
                    top: int = ((0 if field else platform.getYP())) + ((0 if whole else rectangles[r + 1]))
                    bottom: int = (platform.getY2() if whole else (_jw if (_jw := top + rectangles[r + 3]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    footAtTop: bool = body.initialStep and body.footOrigin and layer.getYP() == top
                    startsOnFloor: bool = (body.initialStep or grid) and not (self.body(platform).jumpThrough) and (footAtTop or layer.getYP() + java_idiv(height, 2) <= top) and layer.getY2() > top
                    if body.vy >= 0.0 and (layer.getY2() <= top or startsOnFloor) and (_jw if (_jw := y + height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) >= top:
                        y = (_jw if (_jw := top - height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        body.flightSpeed = 0.0
                        body.grounded = True
                        body.diving = False
                        body.canJump = True
                        body.vy = 0.0
                        body.remainderY = 0.0
                    elif not (self.body(platform).jumpThrough) and body.vy < 0.0 and layer.getYP() >= bottom and y <= bottom:
                        y = bottom
                        body.flightSpeed = 0.0
                        body.vy = 0.0
                        body.remainderY = 0.0
        if body.grounded:
            body.remainingMillis = 0
        elif wasGrounded and not (takingOff) and body.graceMillis >= 0:
            body.canJump = False
            body.remainingMillis = body.graceMillis
        body.initialStep = False
        layer.setPosition(x, y, layer.getZP())
        layer.updateGDObject(elapsed)
# from java.util.ArrayList import ArrayList
# from java.util.IdentityHashMap import IdentityHashMap
# from java.util.WeakHashMap import WeakHashMap
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layer.GDMutableGrid import GDMutableGrid
# from org.allbinary.game.layer.GDPrimitiveDrawing import GDPrimitiveDrawing
# from org.allbinary.game.layer.GDMarchingField import GDMarchingField
# from org.allbinary.util.BasicArrayList import BasicArrayList


