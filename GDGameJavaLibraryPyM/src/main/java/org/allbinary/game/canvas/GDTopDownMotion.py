# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin


# Top-down controls integrated in seconds, retaining subpixel motion between frames. 
class GDTopDownMotion:
    class Motion:

        def _init_fields(self) -> None:
            from java.util.ArrayList import ArrayList
            if "vx" not in vars(self): self.vx: float = 0.0
            if "vy" not in vars(self): self.vy: float = 0.0
            if "remainderX" not in vars(self): self.remainderX: float = 0.0
            if "remainderY" not in vars(self): self.remainderY: float = 0.0
            if "remainderAngle" not in vars(self): self.remainderAngle: float = 0.0
            if "movementAngle" not in vars(self): self.movementAngle: float = 0.0
            self.speedSetting: float = float(-1)
            self.decelerationSetting: float = float(-1)
            self.defaultControls: int = -1
            if "controls" not in vars(self): self.controls: int = 0
            if "cellSize" not in vars(self): self.cellSize: int = 0
            if "offsetX" not in vars(self): self.offsetX: int = 0
            if "offsetY" not in vars(self): self.offsetY: int = 0
            if "brakingX" not in vars(self): self.brakingX: bool = False
            if "brakingY" not in vars(self): self.brakingY: bool = False
            if "pixelIsometric" not in vars(self): self.pixelIsometric: bool = False
            if "navigationCollision" not in vars(self): self.navigationCollision: bool = False
            if "targetX" not in vars(self): self.targetX: int = 0
            if "targetY" not in vars(self): self.targetY: int = 0
            self.barriers: ArrayList[GDGameLayer] = ArrayList()

        def __init__(self) -> None:
            __class__._init_fields(self)

    def _init_fields(self) -> None:
        from java.util.HashMap import HashMap
        from java.util.WeakHashMap import WeakHashMap
        self.motions: WeakHashMap[GDGameLayer, Motion] = WeakHashMap()
        self.bounds: HashMap[str, list[list[int]]] = HashMap()

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    def reset(self) -> None:
        self.motions.clear()
        self.bounds.clear()
    

    def grid(self, layer: GDGameLayer, cellSize: int, offsetX: int, offsetY: int) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        motion: Motion = self.motion(layer)
        motion.cellSize = cellSize
        motion.offsetX = offsetX
        motion.offsetY = offsetY
    

    def usesGrid(self, layer: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return self.motions.containsKey(layer) and self.motions.get(layer).cellSize > 0
    

    def velocity(self, layer: GDGameLayer, horizontal: bool) -> float:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        motion: Motion = self.motion(layer)
        return (motion.vx if horizontal else motion.vy)
    

    def angle(self, layer: GDGameLayer) -> float:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return self.motion(layer).movementAngle
    

    @staticmethod
    def stoppingCell(position: int, speed: float, deceleration: float, cellSize: int, offset: int) -> int:
        distance: float = (java_fdiv(speed * abs(speed), (2.0 * deceleration)) if deceleration > 0.0 else 0)
        index: float = ((float((_jw if (_jw := position - offset) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + distance) / float(cellSize) if float(cellSize) else java_fdiv((float((_jw if (_jw := position - offset) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + distance), float(cellSize)))
        return (_jw if (_jw := offset + cellSize * java_d2i(((math.floor(index) if speed < 0.0 else math.ceil(index))))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    @staticmethod
    def arrivalVelocity(distance: int, limit: float, deceleration: float, dt: float) -> float:
        if dt <= 0.0:
            return 0.0
        speed: float = (java_fmin(limit, math.sqrt(2.0 * deceleration * float((distance if distance == -2147483648 else abs(distance))))) if deceleration > 0.0 else limit)
        return math.copySign(java_fmin(speed, (float((distance if distance == -2147483648 else abs(distance))) / dt if dt else java_fdiv(float((distance if distance == -2147483648 else abs(distance))), dt))), distance)
    

    # throws Exception
    def animateDirection(self, layer: GDGameLayer, prefix: str, directions: int, offset: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        body: Motion = self.motion(layer)
        if directions < 1 or not (self.moving(layer)):
            return
        degrees: float = math.degrees(math.atan2(body.vy, body.vx)) - offset
        heading: int = math.floorMod((_jw if (_jw := java_round(degrees * float(directions) / 360.0)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), directions)
        animation: str = layer.gdObject.getAnimation((prefix if prefix is not None else "null") + str(heading))
        if layer.gdObject.setAnimation(animation):
            layer.resetAnimation()
    

    def active(self, layer: GDGameLayer, state: GDInstructionState, behavior: str) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if state.enabled(layer, behavior):
            return True
        body: Motion = self.motion(layer)
        body.controls = 0
        body.vx = 0.0
        body.vy = 0.0
        body.remainderX = 0.0
        body.remainderY = 0.0
        body.brakingX = False
        body.brakingY = False
        body.barriers.clear()
        return False
    

    def usePixelIsometry(self, layer: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.motion(layer).pixelIsometric = True
    

    def needsBounds(self) -> bool:
        return java_predicate(self.bounds, "isEmpty")
    

    def registerBounds(self, name: str, animation: int, originX: float, originY: float, polygons: list[list[float]]) -> None:
        from java.util.ArrayList import ArrayList
        rectangles: ArrayList[list[int]] = ArrayList()
        for points in polygons:
            if len(points) < 6:
                continue
            left: float = points[0]
            right: float = left
            top: float = points[1]
            bottom: float = top
            for i in range(2, len(points), 2):
                left = java_fmin(left, points[i])
                right = java_fmax(right, points[i])
                top = java_fmin(top, points[i + 1])
                bottom = java_fmax(bottom, points[i + 1])
            if right > left and bottom > top:
                rectangles.add([java_d2i(math.floor(left - originX)), java_d2i(math.floor(top - originY)), java_d2i(math.ceil(right - originX)), java_d2i(math.ceil(bottom - originY))])
        self.bounds.put((name if name is not None else "null") + "/" + str(animation), rectangles.toArray([None] * (0)))
    

    def motion(self, layer: GDGameLayer) -> Motion:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.motions.containsKey(layer)):
            self.motions.put(layer, GDTopDownMotion.Motion())
        return self.motions.get(layer)
    

    def movingAround(self, layer: GDGameLayer, center: float, tolerance: float) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.moving(layer)):
            return False
        body: Motion = self.motion(layer)
        delta: float = math.degrees(math.atan2(body.vy, body.vx)) - center
        return abs(math.IEEEremainder(delta, 360.0)) <= tolerance
    

    def moving(self, layer: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        body: Motion = self.motions.get(layer)
        return body is not None and (body.vx != 0.0 or body.vy != 0.0)
    

    def remappedControls(self, layer: GDGameLayer, state: GDInstructionState, behavior: str, up: str, left: str, down: str, right: str) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (state.enabled(layer, behavior)):
            return
        if not (java_predicate(up, "isEmpty")) and state.held(up):
            self.control(layer, "Up")
        if not (java_predicate(left, "isEmpty")) and state.held(left):
            self.control(layer, "Left")
        if not (java_predicate(down, "isEmpty")) and state.held(down):
            self.control(layer, "Down")
        if not (java_predicate(right, "isEmpty")) and state.held(right):
            self.control(layer, "Right")
    

    def control(self, layer: GDGameLayer, name: str) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        body: Motion = self.motion(layer)
        if ("Left".lower() == str(name).lower()):
            body.controls |= 1
        if ("Right".lower() == str(name).lower()):
            body.controls |= 2
        if ("Up".lower() == str(name).lower()):
            body.controls |= 4
        if ("Down".lower() == str(name).lower()):
            body.controls |= 8
    

    def useNavigationCollision(self, layer: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.motion(layer).navigationCollision = True
    

    def separate(self, layer: GDGameLayer, obstacle: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        body: Motion = self.motion(layer)
        if not (body.barriers.contains(obstacle)):
            body.barriers.add(obstacle)
        self.pushOut(layer, obstacle, body)
    

    def pushOut(self, layer: GDGameLayer, obstacle: GDGameLayer, body: Motion) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        surfaces: list[int] = obstacle.tileSurfaces
        if surfaces is not GDGameLayer.NO_TILE_SURFACES:
            for i in range(0, len(surfaces), 4):
                self.separateRectangle(layer, body, obstacle.getXP() + surfaces[i], obstacle.getYP() + surfaces[i + 1], obstacle.getXP() + surfaces[i + 2], obstacle.getYP() + surfaces[i + 3])
            return
        key: str = (obstacle.gdObject.name if obstacle.gdObject.name is not None else "null") + "/" + str(obstacle.gdObject.animation)
        if self.bounds.containsKey(key):
            for rectangle in self.bounds.get(key):
                self.separateRectangle(layer, body, obstacle.getXP() + rectangle[0], obstacle.getYP() + rectangle[1], obstacle.getXP() + rectangle[2], obstacle.getYP() + rectangle[3])
        else:
            self.separateRectangle(layer, body, obstacle.getXP(), obstacle.getYP(), obstacle.getXP() + obstacle.gdObject.width, obstacle.getYP() + obstacle.gdObject.height)
    

    def separateRectangle(self, layer: GDGameLayer, body: Motion, minX: int, minY: int, maxX: int, maxY: int) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        x: int = layer.getXP()
        y: int = layer.getYP()
        key: str = (layer.gdObject.name if layer.gdObject.name is not None else "null") + "/" + str(layer.gdObject.animation)
        shapes: list[list[int]] = self.bounds.get(key)
        if shapes is not None:
            for shape in shapes:
                self.resolveOverlap(layer, body, layer.getXP() + shape[2] - minX, maxX - layer.getXP() - shape[0], layer.getYP() + shape[3] - minY, maxY - layer.getYP() - shape[1])
        else:
            self.resolveOverlap(layer, body, (_jw if (_jw := x + layer.gdObject.width - minX) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := maxX - x) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + layer.gdObject.height - minY) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := maxY - y) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    

    def resolveOverlap(self, layer: GDGameLayer, body: Motion, left: int, right: int, top: int, bottom: int) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        x: int = layer.getXP()
        y: int = layer.getYP()
        if left <= 0 or right <= 0 or top <= 0 or bottom <= 0:
            return
        if min(left, right) < min(top, bottom):
            layer.setPosition((_jw if (_jw := x + (((_jw if (_jw := -left) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if left < right else right))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), y, layer.getZP())
            body.vx = 0.0
            body.remainderX = 0.0
        else:
            layer.setPosition(x, (_jw if (_jw := y + (((_jw if (_jw := -top) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if top < bottom else bottom))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), layer.getZP())
            body.vy = 0.0
            body.remainderY = 0.0
        layer.updateGDObject(0)
    

    def ignoreDefaultControls(self, layer: GDGameLayer, ignore: bool) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.motion(layer).defaultControls = (0 if ignore else 1)
    

    def setting(self, layer: GDGameLayer, speed: bool, initial: float) -> float:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        motion: Motion = self.motion(layer)
        setting: float = (motion.speedSetting if speed else motion.decelerationSetting)
        return (initial if setting < 0.0 else setting)
    

    def configure(self, layer: GDGameLayer, speed: bool, value: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if speed:
            setattr((_jt0 := self.motion(layer)), "speedSetting", java_fmax(0, value))
        else:
            setattr((_jt0 := self.motion(layer)), "decelerationSetting", java_fmax(0, value))
    

    # throws Exception
    def step(self, layer: GDGameLayer, state: GDInstructionState, elapsed: long, initialControls: bool, diagonals: bool, defaultSpeed: float, acceleration: float, defaultDeceleration: float, rotate: bool, turnRate: float, offset: float, movementOffset: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        body: Motion = self.motion(layer)
        speed: float = (defaultSpeed if body.speedSetting < 0.0 else body.speedSetting)
        defaults: bool = (initialControls if body.defaultControls < 0 else body.defaultControls == 1)
        deceleration: float = (defaultDeceleration if body.decelerationSetting < 0.0 else body.decelerationSetting)
        dt: float = float(max(0, elapsed)) * 0.001
        keys: int = body.controls
        body.controls = 0
        x: int = (_jw if (_jw := ((1 if (keys & 2) != 0 or defaults and state.held("Right") else 0)) - ((1 if (keys & 1) != 0 or defaults and state.held("Left") else 0))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        y: int = (0 if not (diagonals) and x != 0 else (_jw if (_jw := ((1 if (keys & 8) != 0 or defaults and state.held("Down") else 0)) - ((1 if (keys & 4) != 0 or defaults and state.held("Up") else 0))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        grid: bool = body.cellSize > 0 and movementOffset == 0.0
        brakeX: bool = grid and x == 0 and abs(body.vx) > 0.00001
        brakeY: bool = grid and y == 0 and abs(body.vy) > 0.00001
        if brakeX and not (body.brakingX):
            body.targetX = GDTopDownMotion.stoppingCell(layer.getXP(), body.vx, deceleration, body.cellSize, body.offsetX)
        if brakeY and not (body.brakingY):
            body.targetY = GDTopDownMotion.stoppingCell(layer.getYP(), body.vy, deceleration, body.cellSize, body.offsetY)
        body.brakingX = brakeX
        body.brakingY = brakeY
        active: bool = x != 0 or y != 0
        heading: float = math.atan2(y, x) + math.radians(movementOffset)
        goalX: float = (speed * math.cos(heading) if active else 0)
        goalY: float = (speed * math.sin(heading) if active else 0)
        difference: float = math.hypot(goalX - body.vx, goalY - body.vy)
        limit: float = dt * ((acceleration if active else deceleration))
        if difference <= limit:
            body.vx = goalX
            body.vy = goalY
        else:
            body.vx += ((goalX - body.vx) * limit / difference if difference else java_fdiv((goalX - body.vx) * limit, difference))
            body.vy += ((goalY - body.vy) * limit / difference if difference else java_fdiv((goalY - body.vy) * limit, difference))
        if brakeX:
            body.vx = GDTopDownMotion.arrivalVelocity(body.targetX - layer.getXP(), speed, deceleration, dt)
            if not (diagonals):
                body.vy = 0.0
        if brakeY:
            body.vy = GDTopDownMotion.arrivalVelocity(body.targetY - layer.getYP(), speed, deceleration, dt)
            if not (diagonals):
                body.vx = 0.0
        if not (self.moving(layer)):
            body.barriers.clear()
            return
        body.movementAngle = math.degrees(math.atan2(body.vy, body.vx))
        if body.pixelIsometric:
            projected: float = math.sqrt(0.5) * dt
            body.remainderX += (body.vx - body.vy) * projected
            body.remainderY += (body.vx + body.vy) * projected * 0.5
        else:
            body.remainderX += body.vx * dt
            body.remainderY += body.vy * dt
        dx: int = java_d2i(body.remainderX)
        dy: int = java_d2i(body.remainderY)
        body.remainderX -= float(dx)
        body.remainderY -= float(dy)
        if rotate:
            diff: float = math.IEEEremainder(math.degrees(math.atan2(body.vy, body.vx)) + offset - layer.gdObject.Angle(), 360)
            body.remainderAngle += java_fmax(-turnRate * dt, java_fmin(diff, turnRate * dt))
            change: int = java_d2i(body.remainderAngle)
            body.remainderAngle -= float(change)
            if change != 0:
                layer.gdObject.setAngle(((int((layer.gdObject.Angle() + change)) + 32768) % 65536 - 32768), layer)
        if brakeX and layer.getXP() + dx == body.targetX:
            body.vx = 0.0
            body.remainderX = 0.0
        if brakeY and layer.getYP() + dy == body.targetY:
            body.vy = 0.0
            body.remainderY = 0.0
        nextX: int = layer.getXP() + dx
        nextY: int = layer.getYP() + dy
        if body.navigationCollision and not (state.navigation.traversable(nextX, nextY)):
            if state.navigation.traversable(nextX, layer.getYP()):
                nextY = layer.getYP()
            elif state.navigation.traversable(layer.getXP(), nextY):
                nextX = layer.getXP()
            else:
                nextX = layer.getXP()
                nextY = layer.getYP()
        body.navigationCollision = False
        layer.setPosition(nextX, nextY, layer.getZP())
        layer.updateGDObject(elapsed)
        for barrier in body.barriers:
            if not (java_predicate(barrier, "isDestroyed")):
                self.pushOut(layer, barrier, body)
        body.barriers.clear()
# from java.util.ArrayList import ArrayList
# from java.util.HashMap import HashMap
# from java.util.WeakHashMap import WeakHashMap
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer


