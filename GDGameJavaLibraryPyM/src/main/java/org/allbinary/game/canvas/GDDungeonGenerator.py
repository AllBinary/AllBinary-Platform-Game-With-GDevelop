# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
import random
from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin


# Event extension implemented with tile coordinates. Positive cells are one-based room IDs. 
class GDDungeonGenerator:
    CORRIDOR: int = -1
    FLOOR: int = -2
    MAX_CELLS: int = 65536

    def _init_fields(self) -> None:
        from java.util.ArrayList import ArrayList
        if "random" not in vars(self): self.random: random.Random = None
        if "width" not in vars(self): self.width: int = 0
        if "height" not in vars(self): self.height: int = 0
        if "tiles" not in vars(self): self.tiles: list[int] = None
        self.rooms_field: ArrayList[list[int]] = ArrayList()
        if "steps" not in vars(self): self.steps: int = 0
        if "restarts" not in vars(self): self.restarts: int = 0
    

    def __init__(self, width: int, height: int, random: random.Random) -> None:
        __class__._init_fields(self)
        if width < 3 or height < 3 or width > java_idiv(GDDungeonGenerator.MAX_CELLS, height):
            raise ValueError("Invalid dungeon grid")
        self.width = width
        self.height = height
        self.tiles = [0] * (((((width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        self.random = random
    

    def range(self, min: int, max: int) -> int:
        return (_jw if (_jw := min + self.random.randrange(__import__("builtins").max(1, (_jw if (_jw := max - min + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    def free(self, x: int, y: int, w: int, h: int) -> bool:
        for row in range((_jw if (_jw := y - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + h) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1):
            for col in range((_jw if (_jw := x - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := x + w) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1):
                if self.tiles[row * self.width + col] != 0:
                    return False
        return True
    

    def rooms(self, count: int, minW: int, maxW: int, minH: int, maxH: int, attempts: int, thickness: int, loop: bool, extra: int) -> None:
        if minW > (_jw if (_jw := self.width - 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) or minH > (_jw if (_jw := self.height - 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
            return
        attempt = 0
        while attempt < attempts and self.rooms_field.size() < count:
            w: int = self.range(max(1, minW), min((_jw if (_jw := self.width - 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), maxW))
            h: int = self.range(max(1, minH), min((_jw if (_jw := self.height - 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), maxH))
            x: int = self.range(1, (_jw if (_jw := self.width - w - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            y: int = self.range(1, (_jw if (_jw := self.height - h - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if not (self.free(x, y, w, h)):
                attempt += 1; continue
            self.rooms_field.add([x, y, w, h])
            for row in range(y, (_jw if (_jw := y + h) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                for col in range(x, (_jw if (_jw := x + w) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                    self.tiles.__setitem__(row * self.width + col, self.rooms_field.size())
            attempt += 1
        size: int = self.rooms_field.size()
        if size < 2:
            return
        for i in range(1, size):
            self.join((_jw if (_jw := i - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), i, thickness)
        if loop and size > 2:
            self.join((_jw if (_jw := size - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0, thickness)
        for i in range(0, extra):
            start: int = self.random.randrange(size)
            self.join(start, java_irem(((_jw if (_jw := start + self.range(1, (_jw if (_jw := size - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), size), thickness)
    

    def join(self, from_: int, to: int, thickness: int) -> None:
        a: list[int] = self.rooms_field.get(from_)
        b: list[int] = self.rooms_field.get(to)
        x: int = (_jw if (_jw := a[0] + java_idiv(a[2], 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        y: int = (_jw if (_jw := a[1] + java_idiv(a[3], 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        targetX: int = (_jw if (_jw := b[0] + java_idiv(b[2], 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        targetY: int = (_jw if (_jw := b[1] + java_idiv(b[3], 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        horizontal: bool = bool(self.random.getrandbits(1))
        size: int = max(1, min(thickness, min(self.width, self.height)))
        while x != targetX or y != targetY:
            if x != targetX and (horizontal or y == targetY):
                x = (_jw if (_jw := x + (1 if x < targetX else -1)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            else:
                y = (_jw if (_jw := y + (1 if y < targetY else -1)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            for row in range(max(1, (_jw if (_jw := y - java_idiv(size, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), min((_jw if (_jw := self.height - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + java_idiv(((_jw if (_jw := size + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
                for col in range(max(1, (_jw if (_jw := x - java_idiv(size, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), min((_jw if (_jw := self.width - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := x + java_idiv(((_jw if (_jw := size + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
                    cell: int = (_jw if (_jw := row * self.width + col) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if self.tiles[cell] == 0:
                        self.tiles[cell] = GDDungeonGenerator.CORRIDOR
            self.steps = self.steps + 1 if self.steps != 2147483647 else -2147483648
    

    def cave(self, fraction: float, brush: int, border: int) -> None:
        margin: int = max(1, border)
        if margin > java_idiv(((_jw if (_jw := min(self.width, self.height) - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2):
            return
        target: int = min((_jw if (_jw := (self.width - 2 * margin) * (self.height - 2 * margin)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := java_round(java_fmin(1, fraction) * float(len(self.tiles)))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        frontier: list[int] = [0] * (len(self.tiles))
        queued: list[bool] = [False] * (len(self.tiles))
        center: int = (_jw if (_jw := java_idiv(self.height, 2) * self.width + java_idiv(self.width, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        head: int = center
        frontier[0] = head
        queued[head] = True
        active: int = 1
        carved: int = 0
        retraced: int = 0
        directions: list[int] = [1, -1, self.width, (_jw if (_jw := -self.width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
        size: int = max(1, min(brush, min(self.width, self.height)))
        while carved < target and active > 0:
            if retraced >= (_jw if (_jw := size * 4) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
                index: int = self.random.randrange(active)
                head = frontier[index]
                frontier.__setitem__(index, frontier[(active := active - 1 if active > -1073741823 else (active - 1 if active != -2147483648 else 2147483647))])
                if self.tiles[head] != 0:
                    continue
                self.restarts = self.restarts + 1 if self.restarts != 2147483647 else -2147483648
            previous: int = carved
            x: int = java_irem(head, self.width)
            y: int = java_idiv(head, self.width)
            for row in range(max(margin, (_jw if (_jw := y - java_idiv(size, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), min((_jw if (_jw := self.height - margin) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + java_idiv(((_jw if (_jw := size + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
                for col in range(max(margin, (_jw if (_jw := x - java_idiv(size, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), min((_jw if (_jw := self.width - margin) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := x + java_idiv(((_jw if (_jw := size + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
                    cell: int = (_jw if (_jw := row * self.width + col) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if self.tiles[cell] != 0:
                        continue
                    self.tiles[cell] = GDDungeonGenerator.FLOOR
                    carved = carved + 1 if carved != 2147483647 else -2147483648
                    for delta in directions:
                        next: int = (_jw if (_jw := cell + delta) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        nx: int = java_irem(next, self.width)
                        ny: int = java_idiv(next, self.width)
                        if not (queued[next]) and self.tiles[next] == 0 and nx >= margin and nx < (_jw if (_jw := self.width - margin) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) and ny >= margin and ny < (_jw if (_jw := self.height - margin) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
                            frontier[((active := active + 1) - 1 if active < 1073741823 else ((active := active + 1) - 1 if active != 2147483647 else (active := -2147483648) + 4294967295))] = next
                            queued[next] = True
            self.steps = self.steps + 1 if self.steps != 2147483647 else -2147483648
            retraced = ((_jw if (_jw := retraced + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if previous == carved else 0)
            next: int = (_jw if (_jw := head + directions[self.random.randrange(4)]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if java_irem(next, self.width) < margin or java_irem(next, self.width) >= (_jw if (_jw := self.width - margin) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) or java_idiv(next, self.width) < margin or java_idiv(next, self.width) >= (_jw if (_jw := self.height - margin) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
                head = center
                self.restarts = self.restarts + 1 if self.restarts != 2147483647 else -2147483648
            else:
                head = next
    

    def neighbors(self, cell: int) -> int:
        count: int = 0
        for dy in range(-1, 1 + 1):
            for dx in range(-1, 1 + 1):
                x: int = (_jw if (_jw := java_irem(cell, self.width) + dx) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                y: int = (_jw if (_jw := java_idiv(cell, self.width) + dy) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if (dx == 0 and dy == 0) or x < 0 or y < 0 or x >= self.width or y >= self.height:
                    continue
                adjacent: int = self.tiles[y * self.width + x]
                if adjacent != 0:
                    count = count + 1 if count != 2147483647 else -2147483648
        return count
    

    def entrance(self, cell: int) -> bool:
        return self.tiles[cell] == GDDungeonGenerator.CORRIDOR and (self.tiles[cell - 1] > 0 or self.tiles[cell + 1] > 0 or self.tiles[cell - self.width] > 0 or self.tiles[cell + self.width] > 0)
    

    @staticmethod
    def enabled(value: str) -> bool:
        return ("yes".lower() == str(value).lower()) or ("true".lower() == str(value).lower()) or java_equals("1", value)
    

    # throws Exception
    @staticmethod
    def generate(call: GDInstruction, cave: bool, objects: HashMap[str, GDExtensionObjectList], images: HashMap[str, str]) -> bool:
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from java.util.HashMap import HashMap
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        tile: int = int(call.n(1))
        width: int = int(call.n(2))
        height: int = int(call.n(3))
        if tile <= 0 or width < 3 or height < 3 or width > java_idiv(GDDungeonGenerator.MAX_CELLS, height) or tile > java_idiv(2147483647, max(width, height)):
            return False
        map: GDDungeonGenerator = GDDungeonGenerator(width, height, call.state.instanceRandom)
        layer: str = GDInstructionOperands.unquote(call.p((6 if cave else 8)))
        clear: bool = GDDungeonGenerator.enabled(call.p((11 if cave else 19)))
        floor: str = call.p(5)
        wall: str = call.p((12 if cave else 20))
        if not (objects.containsKey(floor)) or (not (cave) and not (objects.containsKey(call.p(6)))):
            return False
        if cave:
            map.cave(call.n(8), int(call.n(9)), int(call.n(10)))
        else:
            map.rooms(int(call.n(7)), int(call.n(9)), int(call.n(10)), int(call.n(11)), int(call.n(12)), int(call.n(15)), int(call.n(17)), GDDungeonGenerator.enabled(call.p(16)), int(call.n(18)))
        call.variables.set(call.scene, "__DungeonGenerator.StepsTaken", map.steps)
        call.variables.set(call.scene, "__DungeonGenerator.WalkerRestarts", map.restarts)
        state: GDInstructionState = call.state
        if state.dungeonLayers.add(layer):
            state.centerWorldView(layer, java_divide(((_jw if (_jw := width * tile) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - call.util.SceneWindowWidth()), 2), java_divide(((_jw if (_jw := height * tile) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - call.util.SceneWindowHeight()), 2))
            preview: float = call.numericVariable(call.scene, "ZoomTarget")
            if preview > 0.0:
                state.setCameraZoom(layer, preview)
        for i in range(0, map.rooms_field.size()):
            bounds: list[int] = map.rooms_field.get(i)
            room: GDGameLayer = GDDungeonGenerator.place(state, objects.get(floor), images.get(floor), layer, (_jw if (_jw := tile * bounds[0]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := tile * bounds[1]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := tile * bounds[2]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := tile * bounds[3]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            state.variables.set(room.gdObject, "__DungeonGenerator.RoomID", (_jw if (_jw := i + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            state.variables.set(room.gdObject, "__DungeonGenerator.RoomWidth", bounds[2])
            state.variables.set(room.gdObject, "__DungeonGenerator.RoomHeight", bounds[3])
            state.variables.set(room.gdObject, "__DungeonGenerator.Visited", True)
        for cell in range(0, len(map.tiles)):
            kind: int = map.tiles[cell]
            if kind > 0:
                continue
            name: str = None
            if kind == GDDungeonGenerator.FLOOR:
                name = floor
            elif kind == GDDungeonGenerator.CORRIDOR:
                name = call.p(6)
            elif objects.containsKey(wall) and map.neighbors(cell) != 0:
                name = wall
            elif not (clear) and objects.containsKey(call.p(4)):
                name = call.p(4)
            else:
                continue
            item: GDGameLayer = GDDungeonGenerator.place(state, objects.get(name), images.get(name), layer, (_jw if (_jw := tile * (java_irem(cell, width))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := tile * (java_idiv(cell, width))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), tile, tile)
            if kind == GDDungeonGenerator.CORRIDOR:
                state.variables.set(item.gdObject, "__DungeonGenerator.IsRoomEntrance", (1 if map.entrance(cell) else 0))
            elif kind == GDDungeonGenerator.FLOOR and GDDungeonGenerator.enabled(call.p(13)):
                state.variables.set(item.gdObject, "__DungeonGenerator.Neighbors", map.neighbors(cell))
        return True
    

    # throws Exception
    @staticmethod
    def place(state: GDInstructionState, factory: GDExtensionObjectList, image: str, layer: str, x: int, y: int, width: int, height: int) -> GDGameLayer:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layout.GDObject import GDObject
        item: GDGameLayer = factory.createSized(state, x, y, layer, width, height, (GDObject.NO_SHARED_FRAME if java_predicate(image, "isEmpty") else state.worldImage(image)))
        item.setTextGeometry(width, height)
        item.viewZoom = state.cameraZoom(layer)
        item.viewOriginX = state.cameraLeft(layer)
        item.viewOriginY = state.cameraTop(layer)
        return item
# from java.util.ArrayList import ArrayList
# from java.util.HashMap import HashMap
# from java.util.Random import Random
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.GDObject import GDObject


