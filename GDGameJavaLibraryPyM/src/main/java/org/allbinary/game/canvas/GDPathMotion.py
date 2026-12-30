# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_new_inner
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from java.lang.JavaRuntimeStatic import JavaLambda
from java.lang.JavaRuntimeStatic import lazy_static


# Cell paths with rectangular obstacle costs, in layer coordinates. 
class GDPathMotion:
    GRID: Navigation = None
    factory: NavigationFactory = None
    EMPTY: GDPathMotion = None
    # Optional mesh providers work in grid units and return XYZ triples with both endpoints. 
    # Java interface
    class Navigation:
        

        def findPath(self, startX: float, startY: float, endX: float, endY: float) -> list[float]:
            raise NotImplementedError()
    # Java interface
    class NavigationFactory:
        

        def bake(self, cells: str, columns: int, rows: int) -> Navigation:
            raise NotImplementedError()
    class Obstacle:

        def _init_fields(self) -> None:
            if "objects" not in vars(self): self.objects: BasicArrayList = None
            if "cost" not in vars(self): self.cost: float = 0.0
        

        def __init__(self, objects: BasicArrayList, cost: float) -> None:
            from org.allbinary.util.BasicArrayList import BasicArrayList
            __class__._init_fields(self)
            self.objects = objects
            self.cost = cost
    class Node(object):

        def _init_fields(self) -> None:
            if "id" not in vars(self): self.id: int = 0
            if "score" not in vars(self): self.score: float = 0.0
        

        def __init__(self, id: int, score: float) -> None:
            __class__._init_fields(self)
            self.id = id
            self.score = score
        

        def compareTo(self, other: Node) -> int:
            return Double.compare(self.score, other.score)
    class Route:

        def _init_fields(self) -> None:
            from java.util.ArrayList import ArrayList
            self.points: ArrayList[list[int]] = ArrayList()
            if "x" not in vars(self): self.x: float = 0.0
            if "y" not in vars(self): self.y: float = 0.0
            if "speed" not in vars(self): self.speed: float = 0.0
            if "angle" not in vars(self): self.angle: float = 0.0
            if "heading" not in vars(self): self.heading: float = 0.0
            if "targetX" not in vars(self): self.targetX: int = 0
            if "targetY" not in vars(self): self.targetY: int = 0
            if "next" not in vars(self): self.next: int = 0
            self.pending: bool = True
            if "failedRefresh" not in vars(self): self.failedRefresh: bool = False
        

        def __init__(self, anyType: GDObject, x: int, y: int) -> None:
            from org.allbinary.game.layout.GDObject import GDObject
            __class__._init_fields(self)
            self.x = anyType.X()
            self.y = anyType.Y()
            self.angle = anyType.Angle()
            self.targetX = x
            self.targetY = y

    def _init_fields(self) -> None:
        from java.util.ArrayList import ArrayList
        from java.util.WeakHashMap import WeakHashMap
        self.provider: Navigation = GDPathMotion.GRID
        self.obstacles_field: ArrayList[Obstacle] = ArrayList()
        self.speedLimits: WeakHashMap[GDGameLayer, float] = WeakHashMap()
        self.grids: WeakHashMap[GDGameLayer, list[int]] = WeakHashMap()
        self.routes: WeakHashMap[GDGameLayer, Route] = WeakHashMap()
        self.navigationCells: str = ""
        if "originX" not in vars(self): self.originX: int = 0
        if "originY" not in vars(self): self.originY: int = 0
        if "columns" not in vars(self): self.columns: int = 0
        if "rows" not in vars(self): self.rows: int = 0
        if "cellWidth" not in vars(self): self.cellWidth: int = 0
        if "cellHeight" not in vars(self): self.cellHeight: int = 0
        self.navigationObstacles: str = ""

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    @staticmethod
    def registerNavigation(factory: NavigationFactory) -> None:
        GDPathMotion.factory = factory
    

    def movingAround(self, layer: GDGameLayer, angle: float, tolerance: float) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        route: Route = self.routes.get(layer)
        return route is not None and route.speed > 0.0 and abs(math.IEEEremainder(route.heading - angle, 360)) <= tolerance
    

    def speed(self, layer: GDGameLayer) -> float:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        route: Route = self.routes.get(layer)
        return (0.0 if route is None else route.speed)
    

    def found(self, layer: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        route: Route = self.routes.get(layer)
        return route is not None and not (route.pending) and not (route.failedRefresh) and not (java_predicate(route.points, "isEmpty"))
    

    def paint(self, layer: GDGameLayer, graphics: Graphics, x: int, y: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        route: Route = self.routes.get(layer)
        if route is None or route.pending:
            return
        previous: int = graphics.getColor()
        graphics.setColor(0x4a4a4a)
        startX: int = (_jw if (_jw := x + java_idiv(layer.gdObject.width, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        startY: int = (_jw if (_jw := y + java_idiv(layer.gdObject.height, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        for index in range(route.next, route.points.size()):
            node: list[int] = route.points.get(index)
            nextX: int = (_jw if (_jw := x + node[0]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - layer.gdObject.X() + java_idiv(layer.gdObject.width, 2)
            nextY: int = (_jw if (_jw := y + node[1]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - layer.gdObject.Y() + java_idiv(layer.gdObject.height, 2)
            graphics.drawLine(startX, startY, nextX, nextY)
            graphics.drawLine(startX, (_jw if (_jw := startY + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), nextX, (_jw if (_jw := nextY + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            startX = nextX
            startY = nextY
        graphics.setColor(previous)
    

    def limit(self, layer: GDGameLayer) -> float:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return self.speedLimits.getOrDefault(layer, 0.0)
    

    def setSpeedLimit(self, layer: GDGameLayer, limit: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.speedLimits.put(layer, java_fmax(0, limit))
    

    def containsObstacle(self, obstacle: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return not (java_predicate(self.navigationCells, "isEmpty")) and ("|" + (obstacle.gdObject.name if obstacle.gdObject.name is not None else "null") + "|" in self.navigationObstacles)
    

    # throws Exception
    def traversable(self, x: int, y: int) -> bool:
        return self.cost(x, y, 0, 0) > 0.0
    

    def setNavigation(self, cells: str, x: int, y: int, width: int, height: int, cellWidth: int, cellHeight: int, obstacles: str) -> None:
        if self.columns == width and self.rows == height and self.originX == x and self.originY == y and self.cellWidth == cellWidth and self.cellHeight == cellHeight and java_equals(self.navigationCells, cells) and java_equals(self.navigationObstacles, obstacles):
            return
        if len(cells) != (_jw if (_jw := width * height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) or cellWidth < 1 or cellHeight < 1:
            raise ValueError("Invalid scene navigation dimensions")
        self.provider = GDPathMotion.factory.bake(cells, width, height)
        self.navigationCells = cells
        self.navigationObstacles = obstacles
        self.originX = x
        self.originY = y
        self.columns = width
        self.rows = height
        self.cellWidth = cellWidth
        self.cellHeight = cellHeight
    

    def distanceSquared(self, layer: GDGameLayer) -> int:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        route: Route = self.routes.get(layer)
        if route is None:
            return 0
        dx: float = layer.gdObject.X() - route.targetX
        dy: float = layer.gdObject.Y() - route.targetY
        return java_d2i((dx * dx + dy * dy))
    

    def moving(self, layer: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return self.found(layer) and self.speed(layer) > 0.0
    

    def reached(self, layer: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return not (self.routes.containsKey(layer))
    

    # throws Exception
    def stepNavigation(self, layer: GDGameLayer, state: GDInstructionState, behavior: str, elapsed: long, speed: float, acceleration: float, rotate: bool, rotation: float, offset: float, prefix: str, directions: int, directionOffset: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (state.enabled(layer, behavior)):
            self.routes.remove(layer)
            return
        width: int = max(1, self.cellWidth)
        height: int = max(1, self.cellHeight)
        self.step(layer, elapsed, width, height, True, speed, acceleration, rotate, rotation, offset, 0, self.originX, self.originY)
        if not (self.moving(layer)) or directions <= 0 or java_predicate(prefix, "isEmpty"):
            return
        route: Route = self.routes.get(layer)
        angle: float = route.heading - directionOffset
        direction: int = math.floorMod((_jw if (_jw := java_round(angle * float(directions) / 360.0)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), directions)
        animation: str = layer.gdObject.getAnimation((prefix if prefix is not None else "null") + str(direction))
        if layer.gdObject.setAnimation(animation):
            layer.resetAnimation()
    

    def clear(self) -> None:
        self.provider = GDPathMotion.GRID
        self.navigationCells = ""
        self.obstacles_field.clear()
        self.speedLimits.clear()
        self.grids.clear()
        self.routes.clear()
    

    def beginFrame(self) -> None:
        self.obstacles_field.clear()
    

    def obstacles(self, objects: BasicArrayList, blocked: bool, cost: float) -> None:
        from org.allbinary.util.BasicArrayList import BasicArrayList
        self.obstacles_field.add(GDPathMotion.Obstacle(objects, (-1 if blocked else java_fmax(1, cost))))
    

    # throws Exception
    def destination(self, layer: GDGameLayer, x: int, y: int) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        previous: Route = self.routes.get(layer)
        if previous is not None and previous.targetX == x and previous.targetY == y:
            previous.failedRefresh = False
            return
        route: Route = GDPathMotion.Route(layer.gdObject, x, y)
        if previous is not None and java_round(previous.x) == layer.gdObject.X() and java_round(previous.y) == layer.gdObject.Y():
            route.x = previous.x
            route.y = previous.y
            route.speed = previous.speed
            route.angle = previous.angle
            route.heading = previous.heading
        self.routes.put(layer, route)
        grid: list[int] = self.grids.get(layer)
        if grid is not None:
            self.plan(route, layer, grid[0], grid[1], grid[2] != 0, grid[3], grid[4], grid[5])
            if java_predicate(route.points, "isEmpty") and previous is not None and previous.next < previous.points.size() and java_round(previous.x) == layer.gdObject.X() and java_round(previous.y) == layer.gdObject.Y():
                previous.failedRefresh = True
                self.routes.put(layer, previous)
    

    # throws Exception
    def cellCost(self, costs: list[float], index: int, x: int, y: int, borderX: int, borderY: int) -> float:
        if costs[index] == 0.0:
            costs[index] = self.cost(x, y, borderX, borderY)
        return costs[index]
    

    # throws Exception
    def cost(self, x: int, y: int, borderX: int, borderY: int) -> float:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layout.GDObject import GDObject
        if not (java_predicate(self.navigationCells, "isEmpty")):
            col: int = math.floorDiv((_jw if (_jw := x - self.originX) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.cellWidth)
            row: int = math.floorDiv((_jw if (_jw := y - self.originY) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.cellHeight)
            if col < 0 or row < 0 or col >= self.columns or row >= self.rows:
                return float(-1)
            return float((-1 if self.navigationCells[(_jw if (_jw := row * self.columns + col) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] == '1' else 1))
        rate: float = 1.0
        for set in self.obstacles_field:
            for i in range(0, set.objects.size()):
                obstacle: GDGameLayer = set.objects.get(i)
                if java_predicate(obstacle, "isDestroyed"):
                    continue
                obj: GDObject = obstacle.gdObject
                if x >= obj.X() - borderX and x < obj.X() + obj.width + borderX and y >= obj.Y() - borderY and y < obj.Y() + obj.height + borderY:
                    if set.cost < 0.0:
                        return float(-1)
                    rate = java_fmax(rate, set.cost)
        return rate
    

    # throws Exception
    def plan(self, route: Route, layer: GDGameLayer, width: int, height: int, diagonal: bool, border: int, offsetX: int, offsetY: int) -> None:
        from java.util.Collections import Collections
        from java.util.PriorityQueue import PriorityQueue
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layout.GDObject import GDObject
        route.pending = False
        obj: GDObject = layer.gdObject
        if self.provider is not GDPathMotion.GRID:
            self.findRoute(obj.X(), obj.Y(), route.targetX, route.targetY, route.points)
            return
        halfWidth: int = (0 if java_predicate(layer, "hasPathOrigin") or not (java_predicate(self.navigationCells, "isEmpty")) else java_idiv(obj.width, 2))
        halfHeight: int = (0 if java_predicate(layer, "hasPathOrigin") or not (java_predicate(self.navigationCells, "isEmpty")) else java_idiv(obj.height, 2))
        borderX: int = (_jw if (_jw := halfWidth + border) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        borderY: int = (_jw if (_jw := halfHeight + border) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        sx: int = math.floorDiv(obj.X() + halfWidth - offsetX, width)
        sy: int = math.floorDiv(obj.Y() + halfHeight - offsetY, height)
        tx: int = math.floorDiv((_jw if (_jw := route.targetX + halfWidth - offsetX) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), width)
        ty: int = math.floorDiv((_jw if (_jw := route.targetY + halfHeight - offsetY) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), height)
        if (sx != tx or sy != ty) and self.cost((_jw if (_jw := offsetX + tx * width + java_idiv(width, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := offsetY + ty * height + java_idiv(height, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), borderX, borderY) < 0.0:
            return
        left: int = (_jw if (_jw := min(sx, tx) - 32) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        top: int = (_jw if (_jw := min(sy, ty) - 32) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        cols: int = (_jw if (_jw := abs((_jw if (_jw := tx - sx) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 65) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        rows: int = (_jw if (_jw := abs((_jw if (_jw := ty - sy) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 65) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if cols < 1 or rows < 1 or (_jw if (_jw := cols * rows) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000) > 1000000:
            return
        size: int = (_jw if (_jw := cols * rows) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        start: int = (_jw if (_jw := (sy - top) * cols + sx - left) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end: int = (_jw if (_jw := (ty - top) * cols + tx - left) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        distances: list[float] = [0.0] * (size)
        costs: list[float] = [0.0] * (size)
        parent: list[int] = [0] * (size)
        visited: list[bool] = [False] * (size)
        queue: PriorityQueue[Node] = PriorityQueue()
        queue.add(GDPathMotion.Node(start, 0.0))
        while not (java_predicate(queue, "isEmpty")):
            id: int = queue.remove().id
            if visited[id]:
                continue
            visited[id] = True
            if id == end:
                break
            x: int = java_irem(id, cols)
            y: int = java_idiv(id, cols)
            for dy in range(-1, 1 + 1):
                for dx in range(-1, 1 + 1):
                    if (not (diagonal) and (_jw if (_jw := dx * dy) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) != 0) or (_jw if (_jw := x + dx) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < 0 or (_jw if (_jw := x + dx) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) >= cols or (_jw if (_jw := y + dy) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < 0 or (_jw if (_jw := y + dy) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) >= rows:
                        continue
                    next: int = (_jw if (_jw := id + dx + dy * cols) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if visited[next]:
                        continue
                    px: int = (_jw if (_jw := offsetX + (x + dx + left) * width + java_idiv(width, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    py: int = (_jw if (_jw := offsetY + (y + dy + top) * height + java_idiv(height, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    cost: float = self.cellCost(costs, next, px, py, borderX, borderY)
                    if cost < 0.0 or ((_jw if (_jw := dx * dy) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) != 0 and (self.cellCost(costs, (_jw if (_jw := next - dx) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := px - dx * width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), py, borderX, borderY) < 0.0 or self.cellCost(costs, (_jw if (_jw := next - dy * cols) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), px, (_jw if (_jw := py - dy * height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), borderX, borderY) < 0.0)):
                        continue
                    d: float = distances[id] + math.hypot((_jw if (_jw := dx * width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := dy * height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * cost
                    if distances[next] != 0.0 and distances[next] <= d:
                        continue
                    distances[next] = d
                    parent[next] = id
                    queue.add(GDPathMotion.Node(next, d + math.hypot((_jw if (_jw := (tx - x - dx - left) * width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := (ty - y - dy - top) * height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
        if not (visited[end]):
            return
        route.points.add([route.targetX, route.targetY])
        if end != start:
            v = parent[end]
            while v != start:
                route.points.add([((((offsetX + (java_irem(v, cols) + left) * width + java_idiv(width, 2) - halfWidth) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((offsetY + (java_idiv(v, cols) + top) * height + java_idiv(height, 2) - halfHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)])
                v = parent[v]
        Collections.reverse(route.points)
    

    # throws Exception
    def findRoute(self, x: int, y: int, tx: int, ty: int, points: ArrayList[list[int]]) -> None:
        from java.util.ArrayList import ArrayList
        if not (self.traversable(x, y)) or not (self.traversable(tx, ty)):
            return
        path: list[float] = self.provider.findPath(math.floorDiv((_jw if (_jw := x - self.originX) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.cellWidth) + 0.5, math.floorDiv((_jw if (_jw := y - self.originY) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.cellHeight) + 0.5, math.floorDiv((_jw if (_jw := tx - self.originX) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.cellWidth) + 0.5, math.floorDiv((_jw if (_jw := ty - self.originY) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.cellHeight) + 0.5)
        if len(path) == 0:
            return
        for i in range(3, (_jw if (_jw := len(path) - 3) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 3):
            points.add([((((self.originX + java_round(path[i] * float(self.cellWidth), 32)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((self.originY + java_round(path[i + 1] * float(self.cellHeight), 32)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)])
        points.add([tx, ty])
    

    # throws Exception
    def step(self, layer: GDGameLayer, milliseconds: long, cellWidth: int, cellHeight: int, diagonal: bool, speed: float, acceleration: float, rotate: bool, rotationSpeed: float, offset: float, border: int, offsetX: int, offsetY: int) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layout.GDObject import GDObject
        route: Route = self.routes.get(layer)
        if not (self.grids.containsKey(layer)):
            self.grids.put(layer, [max(1, cellWidth), max(1, cellHeight), (1 if diagonal else 0), border, offsetX, offsetY])
        if route is None or milliseconds <= 0:
            return
        obj: GDObject = layer.gdObject
        if route.pending:
            self.plan(route, layer, max(1, cellWidth), max(1, cellHeight), diagonal, border, offsetX, offsetY)
        seconds: float = float(milliseconds) * 0.001
        limitSpeed: float = self.speedLimits.getOrDefault(layer, speed)
        route.speed = (java_fmin(limitSpeed, route.speed + acceleration * seconds) if acceleration > 0.0 else limitSpeed)
        remaining: float = route.speed * seconds
        while route.next < route.points.size() and remaining > 0.0:
            point: list[int] = route.points.get(route.next)
            dx: float = float(point[0]) - route.x
            dy: float = float(point[1]) - route.y
            distance: float = math.hypot(dx, dy)
            if distance > 0.0:
                route.heading = math.degrees(math.atan2(dy, dx))
            if rotate and distance > 0.0:
                turn: float = math.IEEEremainder(route.heading + offset - route.angle, 360)
                limit: float = rotationSpeed * seconds
                route.angle += java_fmax(-limit, java_fmin(turn, limit))
                obj.setAngle(((int(java_round(route.angle)) + 32768) % 65536 - 32768), layer)
            if distance <= remaining:
                route.x = float(point[0])
                route.y = float(point[1])
                remaining -= distance
                route.next = route.next + 1 if route.next != 2147483647 else -2147483648
            else:
                route.x += (dx * remaining / distance if distance else java_fdiv(dx * remaining, distance))
                route.y += (dy * remaining / distance if distance else java_fdiv(dy * remaining, distance))
                break
        if not (java_predicate(route.points, "isEmpty")):
            (getattr(obj, "setX_j1_2", obj.setX) if type(obj).__name__ == "GDObject" else obj.setX)((_jw if (_jw := java_round(route.x)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            (getattr(obj, "setY_j1_2", obj.setY) if type(obj).__name__ == "GDObject" else obj.setY)((_jw if (_jw := java_round(route.y)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            layer.updatePosition()
        if route.next >= route.points.size():
            self.routes.remove(layer)
# from javax.microedition.lcdui.Graphics import Graphics
# from java.util.ArrayList import ArrayList
# from java.util.Collections import Collections
# from java.util.PriorityQueue import PriorityQueue
# from java.util.WeakHashMap import WeakHashMap
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.util.BasicArrayList import BasicArrayList


def _GDPathMotion_GRID() -> object:
    return JavaLambda(lambda x, y, tx, ty: [0.0] * (0))

lazy_static(GDPathMotion, "GRID", _GDPathMotion_GRID)

def _GDPathMotion_factory() -> object:
    return JavaLambda(lambda cells, columns, rows: GDPathMotion.GRID)

lazy_static(GDPathMotion, "factory", _GDPathMotion_factory)

def _GDPathMotion_EMPTY() -> object:
    return GDPathMotion()

lazy_static(GDPathMotion, "EMPTY", _GDPathMotion_EMPTY)

