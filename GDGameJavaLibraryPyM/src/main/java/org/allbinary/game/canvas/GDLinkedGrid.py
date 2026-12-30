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


# LinkTools searches expand from the targets through the caller's eligible objects. 
class GDLinkedGrid:
    DISTANCE: str = "__linkTools.weightSum"
    class Node:

        def _init_fields(self) -> None:
            if "layer" not in vars(self): self.layer: GDGameLayer = None
            if "cost" not in vars(self): self.cost: float = 0.0
            if "depth" not in vars(self): self.depth: int = 0
        

        def __init__(self, layer: GDGameLayer, cost: float, depth: int) -> None:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            __class__._init_fields(self)
            self.layer = layer
            self.cost = cost
            self.depth = depth
    class Motion:

        def _init_fields(self) -> None:
            from java.util.ArrayList import ArrayList
            self.path: ArrayList[list[int]] = ArrayList()
            if "next" not in vars(self): self.next: int = 0
            if "x" not in vars(self): self.x: float = 0.0
            if "y" not in vars(self): self.y: float = 0.0
            if "speed" not in vars(self): self.speed: float = 0.0
            if "atNode" not in vars(self): self.atNode: bool = False

        def __init__(self) -> None:
            __class__._init_fields(self)
        

        def moving(self) -> bool:
            return self.next < self.path.size()
        

        def arrived(self) -> bool:
            return self.atNode and not (self.moving())
        

        # throws Exception
        def route(self, data: GDInstruction, actor: GDGameLayer, terrain: ArrayList[GDGameLayer], destinations: ArrayList[GDGameLayer], costClass: str) -> bool:
            from java.util.ArrayList import ArrayList
            from java.util.IdentityHashMap import IdentityHashMap
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.util.BasicArrayList import BasicArrayList
            self.path.clear()
            self.next = 0
            self.atNode = False
            self.speed = 0.0
            self.x = actor.gdObject.X()
            self.y = actor.gdObject.Y()
            toward: IdentityHashMap[GDGameLayer, GDGameLayer] = IdentityHashMap()
            available: IdentityHashMap[GDGameLayer, bool] = IdentityHashMap()
            for cell in terrain:
                if not (java_predicate(cell, "isDestroyed")):
                    available.put(cell, True)
            open: ArrayList[Node] = ArrayList()
            for destination in destinations:
                if not (java_predicate(destination, "isDestroyed")):
                    open.add(GDLinkedGrid.Node(destination, 0.0, 0))
                    available.remove(destination)
            field: str = "linktools_Cost." + (costClass if costClass is not None else "null")
            while not (java_predicate(open, "isEmpty")) and not (toward.containsKey(actor)):
                current: Node = open.remove((_jw if (_jw := open.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                linked: BasicArrayList = current.layer.linkedGDGameLayerList
                i = 0
                while i < linked.size():
                    adjacent: GDGameLayer = linked.get(i)
                    if adjacent is actor:
                        toward.put(actor, current.layer)
                        break
                    if available.remove(adjacent) is None:
                        i += 1; continue
                    if not (java_predicate(costClass, "isEmpty")) and not (data.variables.has(adjacent.gdObject, field)):
                        i += 1; continue
                    weight: float = (1 if java_predicate(costClass, "isEmpty") else data.numericVariable(adjacent.gdObject, field))
                    toward.put(adjacent, current.layer)
                    GDLinkedGrid.enqueue(open, GDLinkedGrid.Node(adjacent, current.cost + weight, (_jw if (_jw := current.depth + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                    i += 1
            step: GDGameLayer = actor
            while toward.containsKey(step):
                destination: GDGameLayer = toward.get(step)
                if destination.gdObject.X() != step.gdObject.X() or destination.gdObject.Y() != step.gdObject.Y():
                    self.path.add([destination.gdObject.X(), destination.gdObject.Y()])
                step = destination
            return self.moving()
        

        # throws Exception
        def step(self, actor: GDGameLayer, millis: long, acceleration: float, maximum: float, rotate: bool, rotationSpeed: float, offset: float) -> None:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            if not (self.moving()):
                return
            dt: float = float(millis) / 1000.0
            self.speed = java_fmin(maximum, self.speed + acceleration * dt)
            target: list[int] = self.path.get(self.next)
            dx: float = float(target[0]) - self.x
            dy: float = float(target[1]) - self.y
            remaining: float = math.hypot(dx, dy)
            travel: float = self.speed * dt
            self.atNode = remaining <= travel
            if self.atNode:
                self.x = float(target[0])
                self.y = float(target[1])
                self.next = self.next + 1 if self.next != 2147483647 else -2147483648
                if not (self.moving()):
                    self.speed = 0.0
            else:
                self.x += (dx * travel / remaining if remaining else java_fdiv(dx * travel, remaining))
                self.y += (dy * travel / remaining if remaining else java_fdiv(dy * travel, remaining))
            if rotate:
                heading: float = math.degrees(math.atan2(dy, dx)) + offset
                angle: float = actor.gdObject.Angle()
                turn: float = math.IEEEremainder(heading - angle, 360)
                maxTurn: float = rotationSpeed * dt
                actor.gdObject.setAngle(((int(java_round(angle + java_fmax(-maxTurn, java_fmin(maxTurn, turn)))) + 32768) % 65536 - 32768), actor)
            actor.setPosition((_jw if (_jw := java_round(self.x)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := java_round(self.y)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), actor.getZP())
            actor.updateGDObject(0)
    

    def __init__(self) -> None:
        pass
    

    @staticmethod
    def enqueue(open: ArrayList[Node], node: Node) -> None:
        from java.util.ArrayList import ArrayList
        left: int = 0
        right: int = open.size()
        while left < right:
            middle: int = java_idiv(((_jw if (_jw := left + right) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)
            current: Node = open.get(middle)
            if current.cost < node.cost or (current.cost == node.cost and current.depth < node.depth):
                right = middle
            else:
                left = (_jw if (_jw := middle + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        open.add(left, node)
    

    # throws Exception
    @staticmethod
    def pathAction(data: GDInstruction, operation: str) -> bool:
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        data.collect(data.p(0), data.selection)
        terrain: ArrayList[GDGameLayer] = ArrayList()
        destinations: ArrayList[GDGameLayer] = ArrayList()
        if java_equals(operation, "MoveTo"):
            data.collect(data.p(2), terrain)
            data.collect(data.p(3), destinations)
        result: bool = False
        data.selected = 0
        while data.selected < data.selection.size():
            actor: GDGameLayer = data.selection.get(data.selected)
            if java_predicate(actor, "isDestroyed"):
                data.selected += 1; continue
            if java_equals(operation, "MoveTo"):
                motion: Motion = GDLinkedGrid.Motion()
                if motion.route(data, actor, terrain, destinations, data.text(data.p(4))):
                    data.state.linkMotion.put(actor, motion)
                    result = True
                else:
                    data.state.linkMotion.remove(actor)
                data.selected += 1; continue
            motion: Motion = data.state.linkMotion.get(actor)
            if motion is None:
                data.selected += 1; continue
            if java_equals(operation, "ForgetPath"):
                data.state.linkMotion.remove(actor)
                result = True
            elif java_equals(operation, "HasReachedNode") and motion.atNode or java_equals(operation, "HasReachedDestination") and motion.arrived() or java_equals(operation, "IsMoving") and motion.moving():
                result = True
            data.selected += 1
        return result
    

    # throws Exception
    @staticmethod
    def reach(data: GDInstruction, node: int, weighted: bool) -> bool:
        from java.util.ArrayList import ArrayList
        from java.util.IdentityHashMap import IdentityHashMap
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.util.BasicArrayList import BasicArrayList
        matches: GDInstanceSelection = data.state.picks(node)
        matches.reset()
        candidates: ArrayList[GDGameLayer] = ArrayList()
        data.collectScene(data.p(1), candidates)
        for layer in candidates:
            matches.consider(layer)
        data.collect(data.p(1), candidates)
        available: IdentityHashMap[GDGameLayer, bool] = IdentityHashMap()
        for layer in candidates:
            if not (java_predicate(layer, "isDestroyed")):
                available.put(layer, True)
        targets: ArrayList[GDGameLayer] = ArrayList()
        data.collect(data.p(2), targets)
        if java_predicate(targets, "isEmpty") or java_predicate(available, "isEmpty"):
            return False
        initial: str = (data.text(data.p(3)) if weighted else "")
        limit: float = data.n((4 if weighted else 3))
        costClass: str = data.text(data.p((5 if weighted else 4)))
        maxDepth: float = (data.n(6) if weighted else 2147483647)
        skipFirst: bool = weighted and (("yes".lower() == str(data.p(7)).lower()) or ("true".lower() == str(data.p(7)).lower()))
        path: str = "linktools_Cost." + (costClass if costClass is not None else "null")
        open: ArrayList[Node] = ArrayList()
        for target in targets:
            if java_predicate(target, "isDestroyed"):
                continue
            start: float = (0 if java_predicate(initial, "isEmpty") else data.numericVariable(target.gdObject, initial))
            data.variables.set(target.gdObject, GDLinkedGrid.DISTANCE, start)
            GDLinkedGrid.enqueue(open, GDLinkedGrid.Node(target, start, 0))
        found: bool = False
        while not (java_predicate(open, "isEmpty")):
            current: Node = open.remove((_jw if (_jw := open.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if float(current.depth) >= maxDepth:
                continue
            links: BasicArrayList = current.layer.linkedGDGameLayerList
            i = 0
            while i < links.size():
                next: GDGameLayer = links.get(i)
                if not (available.containsKey(next)):
                    i += 1; continue
                if not (java_predicate(costClass, "isEmpty")) and not (data.variables.has(next.gdObject, path)):
                    i += 1; continue
                terrain: float = (1 if java_predicate(costClass, "isEmpty") else data.numericVariable(next.gdObject, path))
                cost: float = (terrain if terrain == 0.0 or weighted else 1)
                if current.cost + cost > limit:
                    i += 1; continue
                sum: float = (current.cost if skipFirst and current.depth == 0 else current.cost + cost)
                available.remove(next)
                matches.include(next)
                found = True
                data.variables.set(next.gdObject, GDLinkedGrid.DISTANCE, sum)
                GDLinkedGrid.enqueue(open, GDLinkedGrid.Node(next, sum, (_jw if (_jw := current.depth + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                i += 1
        return found
    

    # throws Exception
    @staticmethod
    def snap(data: GDInstruction) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        width: float = data.n(2)
        height: float = data.n(3)
        if not (width > 0.0 and height > 0.0):
            return False
        offsetX: float = data.n(4)
        offsetY: float = data.n(5)
        data.collect(data.p(1), data.selection)
        for layer in data.selection:
            if java_predicate(layer, "isDestroyed"):
                continue
            x: float = java_fdiv((layer.gdObject.X() - offsetX), width)
            y: float = java_fdiv((layer.gdObject.Y() - offsetY), height)
            col: int = java_round(2.0 * x)
            row: int = java_round(2.0 * y)
            if java_irem(((_jw if (_jw := col + row) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000)), 2) != 0:
                dx: float = x - float(col) * 0.5
                dy: float = y - float(row) * 0.5
                if abs(dx) > abs(dy):
                    col = (_jw if (_jw := col + (1 if dx > 0.0 else -1)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000)
                else:
                    row = (_jw if (_jw := row + (1 if dy > 0.0 else -1)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000)
            layer.setPosition((_jw if (_jw := java_round(offsetX + float(col) * 0.5 * width)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := java_round(offsetY + float(row) * 0.5 * height)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), layer.getZP())
            layer.updateGDObject(0)
        return True
    

    # throws Exception
    @staticmethod
    def linkIsometric(data: GDInstruction) -> bool:
        from org.allbinary.game.canvas.GDInstruction import GDInstruction
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        width: float = data.n(3)
        height: float = data.n(4)
        if not (width > 0.0 and height > 0.0):
            return False
        diagonal: bool = ("yes".lower() == str(data.p(5)).lower()) or ("true".lower() == str(data.p(5)).lower())
        neighbors: ArrayList[GDGameLayer] = ArrayList()
        data.collect(data.p(1), data.selection)
        data.collect(data.p(2), neighbors)
        for source in data.selection:
            if java_predicate(source, "isDestroyed"):
                continue
            for neighbor in neighbors:
                if source is neighbor or java_predicate(neighbor, "isDestroyed"):
                    continue
                x: float = abs(source.gdObject.X() - neighbor.gdObject.X())
                y: float = abs(source.gdObject.Y() - neighbor.gdObject.Y())
                if GDLinkedGrid.inCell(x - width * 0.5, y - height * 0.5, width, height) or (diagonal and (GDLinkedGrid.inCell(x - width, y, width, height) or GDLinkedGrid.inCell(x, y - height, width, height))):
                    GDInstruction.link(source, neighbor)
        return True
    

    @staticmethod
    def inCell(x: float, y: float, width: float, height: float) -> bool:
        return (abs(x) / width if width else java_fdiv(abs(x), width)) + (abs(y) / height if height else java_fdiv(abs(y), height)) < 0.5
# from java.util.ArrayList import ArrayList
# from java.util.IdentityHashMap import IdentityHashMap
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.util.BasicArrayList import BasicArrayList


